-- liquibase formatted sql
-- changeset HALO:1764324958513 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_signal_from_ext_src.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_signal_from_ext_src.sql:null:4ee5d12c5b75484cdabe17cb559e93ed1cd47397:create

create or replace procedure halo.gom_signal_from_ext_src -------------------------------------------------------------------------------------------------------------------- 
-- Purpose:            Calls external API to receive signals from external sources like FDA.
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update
--                     p_runType : Type of run (source)
-- Author:             Neha Dongre
-- Changes:            Aryan Goel
--                     2023-12-03 PSP, Added API keys, parameters to hardcoded values, added lookup of Run (evdas / openfda), added record population in HALO 
--                     Added the option for maude and calling the procedure to insert the data into table
--                     2024-01-01 PSP: Updated to leave it to the caller proc. to manage workflows. Different sources will now just flag if they are still running or done. 
--                                     Aligned logging in workflow history with the main automation.
--                     2024-01-14 PSP: Updated the data retrieval to run async. (never pull back data when running initially - this ensures that the workflow progresses also when long running data retrieval applies)  
--                     2024-03-03 PSP: Updated to support re-run with new configuration (appended p_instance_id to the DATAELEMENT_NAME - this "resets" everything if re-running the same step again)
--                     2024-07-29 GK:  HLP-8681 Added DBMS_LOB.SUBSTR around DATAELEMENT_VALUE and TO_CLOB around l_jobID before insert to DATAELEMENT_VALUE

--------------------------------------------------------------------------------------------------------------------  
 (
    p_instance_id in number,
    p_runtype     in varchar2,
    p_status      out number -- 1 = done, 0 = pending / ongoing
) as

    l_master_id              number := gom_get_instance_master_id(p_instance_id);
    l_revision               number := gom_current_prec_revision(l_master_id);
    l_api_key                varchar2(4000) := gom_decrypt(gom_get_common_profile_value('OPENFDA', 'API Key'));
    l_ext_url                varchar2(4000) := gom_get_common_profile_value('OPENFDA', 'URL');
    l_params1                varchar2(4000); -- e.g := '{"startdate":"20180515","enddate":"20181215","occurcountry":["US"],"medicinalproduct":["ENBREL","OTEZLA"],"drugindication":["PSORIASIS"]}';
    l_binarydoc              blob;
    l_json_doc               clob;
    l_text                   clob;
    l_comprehend             clob;
    l_error                  clob;
    l_count                  number := 0;
    l_master_description     varchar2(4000);
    l_existingjobs           number := 0;
    l_completedjobs          number := 0;
    l_resp                   clob;
    l_jobid                  varchar2(2000);
    l_presigned_url          varchar2(4000);
    l_jobstatus              varchar2(2000);
    l_waitasyncproc          number := 0;
    type cur_typ is ref cursor;
    c                        cur_typ;
    l_json_response          clob;
    l_is_post_call_completed number := 0;
    l_post_ext_url           varchar2(4000);
    l_source                 varchar2(10);
begin
    halo_db_logger.write_log('SIGNAL', 'HALO', 'GOM_SIGNAL_FROM_EXT_SRC', 'GOM_SIGNAL_FROM_EXT_SRC', 1,
                             'START PROCEDURE');
    begin

      -- Get run details from configuration record
        begin
            select
                case p_runtype
                    when '2' then
                        'openfda'
                    when '3' then
                        'evdas'
                    when '4' then
                        'maude'
                    when '5' then
                        'vigibase'
                    else
                        null
                end
            into l_source
            from
                dual;

            if l_source is null then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Skipping as a relevant source is not selected ('
                               || p_runtype
                               || ')',
                    p_pending_jobs => 0
                );

                p_status := 1;
                return;
            end if;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Unable to find source details ('
                               || l_source
                               || ') from the report config.',
                    p_pending_jobs => 0
                );

                p_status := 1;
                return;
        end;
          
      -- Only process this part the first time (synchronous extraction) - otherwise go to non-sync. processing (PDFs)

        select
            count(*)
        into l_is_post_call_completed
        from
            gom_master_metadata
        where
                master_id = l_master_id
            and master_revision = l_revision
            and dataelement_name = 'execution_id_'
                                   || p_runtype
                                   || p_instance_id
            and dataelement_value is not null;

        if l_is_post_call_completed = 0 then
            l_post_ext_url := l_ext_url
                              || '?source='
                              || l_source;
        
        -- Get filter parameters
            begin
            -- Sample for openfda:
            -- l_params1 := '{"startdate":"20220915","enddate":"20220918","medicinalproduct":["FABRAZYME "]}';																								
                if l_source = 'maude' then
                    l_params1 := get_signal_open_fda_device_params(p_instance_id, l_master_id, l_revision);
                else
                    l_params1 := get_signal_open_fda_params(p_instance_id, l_master_id, l_revision);
                end if;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Unable to get filter parameters for '
                                   || l_source
                                   || ' (please contact your system admin)',
                        p_pending_jobs => 0
                    );

                    p_status := 1;
                    return;
            end;

            if l_params1 is not null then
            -- CALL AWS API
                begin
                    apex_web_service.g_request_headers.delete;
                    apex_web_service.g_request_headers(1).name := 'Content-Type';
                    apex_web_service.g_request_headers(1).value := 'application/json';
                    apex_web_service.g_request_headers(2).name := 'x-api-key';
                    apex_web_service.g_request_headers(2).value := l_api_key;
                    l_json_response := apex_web_service.make_rest_request(
                        p_url         => l_post_ext_url,
                        p_http_method => 'POST',
                        p_body        => l_params1
                    );

                    if apex_web_service.g_status_code not in ( 200, 202 ) then
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => l_source
                                       || ' - Failed to start external data pull (Code: '
                                       || apex_web_service.g_status_code
                                       || ')',
                            p_pending_jobs => 0
                        );

                        l_error := 'ERROR: While posting SIGNAL URL. JSON REQUEST:'
                                   || l_params1
                                   || chr(13)
                                   || chr(10)
                                   || 'JSON RESPONSE:'
                                   || l_json_response
                                   || sqlerrm
                                   || chr(13)
                                   || chr(10)
                                   || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('SIGNAL',
                                                 'HALO',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 4,
                                                 l_master_id
                                                 || chr(10)
                                                 || 'REVISION:'
                                                 || l_revision
                                                 || 'ERROR:'
                                                 || l_error);

                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => l_source || ' - Error occured while invoking API',
                            p_pending_jobs => 0
                        );

                        p_status := 1;
                        return;
                    end if;

                exception
                    when others then
                        halo_db_logger.write_log('SIGNAL',
                                                 'HALO',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 4,
                                                 'Unhandled Exception; Input params:'
                                                 || l_master_id
                                                 || chr(10)
                                                 || 'REVISION:'
                                                 || 'Response:'
                                                 || l_json_response);

                        raise;
                end;
            
             -- Query the JSON data using JSON_TABLE.            
                for rec in (
                    select
                        jt.query_execution_id,
                        jt.error_message
                    from
                        dual,
                        json_table ( l_json_response, '$[*]'
                                columns (
                                    query_execution_id varchar2 ( 50 ) path '$.query_execution_id',
                                    error_message varchar2 ( 200 ) path '$.error_message'
                                )
                            )
                        jt
                ) loop
                    l_jobid := rec.query_execution_id;
                end loop;

                insert into gom_master_metadata (
                    master_id,
                    master_revision,
                    dataelement_name,
                    dataelement_value
                ) values ( l_master_id,
                           l_revision,
                           'execution_id_'
                           || p_runtype
                           || p_instance_id,
                           to_clob(l_jobid) );
                        
            
            -- L_IS_POST_CALL_COMPLETED := 1; /* Force async. execution by NOT setting this - it will be set at next execution of the proc. */
                p_status := 0;
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => l_source || ' - Initiated..',
                    p_pending_jobs => 0
                );

                return; /* Wait until next iteration to try to get the result - avoiding errors in the http call */
            else
                l_is_post_call_completed := 0;
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => l_source || ' - Not enough query filters to run import - make sure to select at least a time period and product(s)'
                    ,
                    p_pending_jobs => 0
                );

                p_status := 1;
                return;
            end if;

        end if;
     
     -- 2nd and subsequent calls to the proc.
        if l_is_post_call_completed > 0 then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => l_source || ' - Fetching query result set.',
                p_pending_jobs => 0
            );

            begin
                select
                    dbms_lob.substr(dataelement_value, 2000)
                into l_jobid
                from
                    gom_master_metadata
                where
                        master_id = l_master_id
                    and master_revision = l_revision
                    and dataelement_name = 'execution_id_'
                                           || p_runtype
                                           || p_instance_id
                    and dataelement_value is not null;

                halo_db_logger.write_log('SIGNAL',
                                         'HALO',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         1,
                                         'JOB ID EXISTS FOR MASTER_ID:'
                                         || l_master_id
                                         || chr(10)
                                         || 'REVISION:'
                                         || l_revision);

            exception
                when no_data_found then
                    halo_db_logger.write_log('SIGNAL',
                                             'HALO',
                                             'GOM_SIGNAL_FROM_EXT_SRC',
                                             'GOM_SIGNAL_FROM_EXT_SRC',
                                             4,
                                             'JOB ID DOES NOT EXISTS FOR MASTER_ID:'
                                             || l_master_id
                                             || chr(10)
                                             || 'REVISION:'
                                             || l_revision);

                    raise;
            end;

            halo_db_logger.write_log('SIGNAL',
                                     'HALO',
                                     'GOM_SIGNAL_FROM_EXT_SRC',
                                     'GOM_SIGNAL_FROM_EXT_SRC',
                                     1,
                                     'JOB ID FETCHED FOR MASTER_ID:'
                                     || l_master_id
                                     || chr(10)
                                     || 'REVISION:'
                                     || l_revision); 
		-- IF JOB iD IS STORED IS STORED IN GOM_MASTER_METADATA THEN CALL THE GET API TO FETCH DATA.     
            if l_jobid is not null then
                halo_db_logger.write_log('SIGNAL',
                                         'HALO',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         1,
                                         'JOB ID :'
                                         || l_jobid
                                         || l_master_id
                                         || chr(10)
                                         || 'REVISION:'
                                         || l_revision); 
            -- We are not logging job ID to end users (internal details only)
            -- GOM_UPDATE_TASK_NOTES(p_instance_id => p_instance_id, P_FLAG => NULL, P_NOTES => 'Jobid received '|| l_jobID, P_PENDING_JOBS => 0); 
                l_ext_url := l_ext_url
                             || '?query_execution_id='
                             || l_jobid;
                halo_db_logger.write_log('SIGNAL',
                                         'HALO',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         1,
                                         'url :'
                                         || l_ext_url
                                         || l_master_id
                                         || chr(10)
                                         || 'REVISION:'
                                         || l_revision); 
            -- CALL AWS API
                begin
                    apex_web_service.g_request_headers.delete;
                    apex_web_service.g_request_headers(1).name := 'Content-Type';
                    apex_web_service.g_request_headers(1).value := 'application/json';
                    apex_web_service.g_request_headers(2).name := 'x-api-key';
                    apex_web_service.g_request_headers(2).value := l_api_key;
                    l_json_response := apex_web_service.make_rest_request(
                        p_url         => l_ext_url,
                        p_http_method => 'GET'
                    );
                    halo_db_logger.write_log('SIGNAL',
                                             'HALO',
                                             'GOM_SIGNAL_FROM_EXT_SRC',
                                             'GOM_SIGNAL_FROM_EXT_SRC',
                                             1,
                                             'json_response :'
                                             || l_json_response
                                             || l_master_id
                                             || chr(10)
                                             || 'REVISION:'
                                             || l_revision);

                    if apex_web_service.g_status_code not in ( 200, 202 ) then
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => l_source
                                       || ' - Failed to get results for job ID '
                                       || l_jobid,
                            p_pending_jobs => 0
                        );

                        l_error := 'ERROR: While posting SIGNAL URL. JSON REQUEST:'
                                   || l_ext_url
                                   || chr(13)
                                   || chr(10)
                                   || 'JSON RESPONSE:'
                                   || l_json_response
                                   || sqlerrm
                                   || chr(13)
                                   || chr(10)
                                   || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('SIGNAL',
                                                 'HALO',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 4,
                                                 l_master_id
                                                 || chr(10)
                                                 || 'REVISION:'
                                                 || l_revision
                                                 || 'ERROR:'
                                                 || l_error);

                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => l_source || ' - Error occured while invoking API',
                            p_pending_jobs => 0
                        );

                        p_status := 1;
                        return;
                    end if;

                exception
                    when others then
                        halo_db_logger.write_log('SIGNAL',
                                                 'HALO',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 4,
                                                 'Unhandled Exception; Input params:'
                                                 || l_master_id
                                                 || chr(10)
                                                 || 'REVISION:'
                                                 || l_revision
                                                 || 'Response:'
                                                 || l_json_response);
                --halo_write_error_log ('INFO: HALO_TRANSFER_MED_PRODUCT_CONFIG: Error in loading PRODUCT: ' || curPRODUCT.PRODUCT_ID || substr(l_json_response, 1, 4000));
                        raise;
                end;
            
             -- Query the JSON data using JSON_TABLE.
                halo_db_logger.write_log('SIGNAL',
                                         'HALO',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         'GOM_SIGNAL_FROM_EXT_SRC',
                                         1,
                                         'api CALLED SUCCESSFULLY'
                                         || l_master_id
                                         || chr(10)
                                         || 'REVISION:'
                                         || l_revision
                                         || 'Response:'
                                         || l_json_response);

                for rec in (
                    select
                        jt.status,
                        jt.presigned_url,
                        jt.error_message
                    from
                        dual,
                        json_table ( l_json_response, '$[*]'
                                columns (
                                    status varchar2 ( 50 ) path '$.status',
                                    presigned_url varchar2 ( 4000 ) path '$.presigned_url',
                                    error_message varchar2 ( 4000 ) path '$.error_message'
                                )
                            )
                        jt
                ) loop
                    l_presigned_url := rec.presigned_url;
                    l_jobstatus := rec.status;
                    --DBMS_OUTPUT.put_line('query_execution_id: ' || rec.query_execution_id);
                end loop;

                halo_db_logger.write_log('SIGNAL', 'HALO', 'GOM_SIGNAL_FROM_EXT_SRC', 'GOM_SIGNAL_FROM_EXT_SRC', 1,
                                         'ATHENA jobStatus ' || l_jobstatus);

                if ( l_jobstatus = 'SUCCEEDED' ) then
                    begin
                        halo_db_logger.write_log('SIGNAL',
                                                 'HALO',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                                 1,
                                                 'PROC GOM_SIGNAL_DATA_INSERT_CALL CALLED WITH PRESIGNEDURL'
                                                 || l_presigned_url
                                                 || chr(10)
                                                 || 'REVISION:'
                                                 || l_revision
                                                 || 'Response:'
                                                 || l_json_response);
                        
                        -- Insert data into HALO signal record    
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => l_source || ' - Getting data',
                            p_pending_jobs => 0
                        );

                        if l_source = 'maude' then
                            gom_signal_device_data_insert_call(l_presigned_url, l_master_id, l_revision);
                        else
                            gom_signal_data_insert_call(l_presigned_url, l_master_id, l_revision, l_source);
                        end if;

                    exception
                        when others then
                            l_error := 'ERROR: WHILE INSETING DATA FROM PRESIGNED URL:'
                                       || l_presigned_url
                                       || chr(13)
                                       || chr(10)
                                       || sqlerrm
                                       || chr(13)
                                       || chr(10)
                                       || dbms_utility.format_error_backtrace();

                            halo_db_logger.write_log('SIGNAL',
                                                     'HALO',
                                                     'GOM_SIGNAL_FROM_EXT_SRC',
                                                     'GOM_SIGNAL_FROM_EXT_SRC',
                                                     4,
                                                     l_master_id
                                                     || chr(10)
                                                     || 'REVISION:'
                                                     || l_revision
                                                     || 'ERROR:'
                                                     || l_error);

                            gom_update_task_notes(
                                p_instance_id  => p_instance_id,
                                p_flag         => 1,
                                p_notes        => l_source || ' - Error occured while inseting data from presigned url. For details, please check the logs.'
                                ,
                                p_pending_jobs => 0
                            );

                    end;

                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => l_source || ' - Retrieved successfully',
                        p_pending_jobs => 0
                    );

                    p_status := 1;
                    return;
                else
                    p_status := 0;
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => l_source
                                   || ' - job status: '
                                   || l_jobstatus,
                        p_pending_jobs => 0
                    );

                    return; -- WAIT FOR THE API TO RESPOND WITH SUCCEEDED STATUS.
                end if;

            else
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => l_source || ' - Not enough query filters to run import - make sure to select at least a time period and product(s)'
                    ,
                    p_pending_jobs => 0
                );

                p_status := 1;
                return;
            end if;

        end if;

    exception
        when others then
            halo_db_logger.write_log('SIGNAL',
                                     'HALO',
                                     'GOM_SIGNAL_FROM_EXT_SRC',
                                     'GOM_SIGNAL_FROM_EXT_SRC',
                                     4,
                                     'ERROR PROCESSESING RECORD. Master Id:'
                                     || l_master_id
                                     || chr(10)
                                     || 'REVISION:'
                                     || l_revision
                                     || '. '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());

            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Unexpected error when processing external source '
                           || l_source
                           || '. '
                           || sqlerrm
                           || '. '
                           || utl_http.get_detailed_sqlerrm,
                p_pending_jobs => null
            );

            p_status := 0;
    end;

end;
/

