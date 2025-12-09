-- liquibase formatted sql
-- changeset HALO:1764246514495 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_push_mq_content.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_push_mq_content.sql:null:d5678d26d7e0d8d093482ad28ac4c53f7c159b7e:create

create or replace procedure halo.gom_push_mq_content (
    p_wf_task_instance_id in number
) as
------------------------------------------------  
-- Purpose: This procedure generates MQ JSON and pass it to CVW
-- Input/Output:   Wf_task_instance_id  
-- Changes:            
--2023-09-29   Vartika Gupta    NVS-133  
--2023-11-08   Vaishnavi Ojha   NVS-133 (Updated the JSON structure according to updated mapping sheet) 
--2024-03-04   Madan Lal        NVS-771 (Updated the retry machanism for push MQ to CVW)
--2024-08-15   PSP,             NVS-1485 Updated the query_status logic to set D based on workflow rather than record deactivation status.
------------------------------------------------ 
    l_master_id             number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision              number := gom_current_prec_revision(l_master_id);
    l_json_object           clob;
    l_api                   varchar2(1000) := gom_get_common_profile_value('MQ_SUBMIT_API', 'MQ_API_URL');
    l_api_key_name          varchar2(1000) := gom_get_common_profile_value('MQ_SUBMIT_API', 'MQ_API_KEY_NAME');
    l_api_key               varchar2(1000) := gom_get_common_profile_value('MQ_SUBMIT_API', 'MQ_API_KEY');
    l_api_auth_name         varchar2(1000) := gom_get_common_profile_value('MQ_SUBMIT_API', 'MQ_API_AUTH_NAME');
    l_api_auth              varchar2(1000) := gom_get_common_profile_value('MQ_SUBMIT_API', 'MQ_API_AUTH');
    l_max_num_retry         number := gom_get_common_profile_value('MQ_SUBMIT_API', 'RETRY_ATTEMPT_PUSH_MQ_TO_CVW');
    l_fail_count            number := 0;
    l_queue_id              number := 0;
    l_response              varchar2(1000);
    v_errorstring           varchar2(255);
    api_invoked_failed_exp exception;
    mq_failed_pushing       number := 0;
    mq_stop_processing_flag number := 0;
begin
--Fetch URL
    begin
        if l_api is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'ERROR: Configuration missing. Could not find target API. Master_id = '
                           || l_master_id
                           || '. Please contact administrator.',
                p_pending_jobs => 0
            );

            halo_db_logger.write_log('MedDRA QUERY',
                                     'HALO',
                                     'GOM_PUSH_MQ_CONTENT',
                                     'GOM_PUSH_MQ_CONTENT',
                                     4,
                                     'ERROR: Configuration missing. Target API is null. Master_id =  '
                                     || l_master_id
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            return;
        end if;
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'ERROR: Configuration missing.Could not find target API. Master_id = '
                           || l_master_id
                           || '. Please contact administrator.',
                p_pending_jobs => 0
            );

            halo_db_logger.write_log('MedDRA QUERY',
                                     'HALO',
                                     'GOM_PUSH_MQ_CONTENT',
                                     'GOM_PUSH_MQ_CONTENT',
                                     4,
                                     'ERROR: Configuration missing.Could not find target API. Master_id =  '
                                     || l_master_id
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            return;
    end;

    select
        count(*)
    into l_fail_count
    from
        gom_cvw_export_status_queue
    where
            master_id = l_master_id
        and revision = l_revision;

    halo_db_logger.write_log('MedDRA QUERY', 'HALO', 'GOM_PUSH_MQ_CONTENT', 'GOM_PUSH_MQ_CONTENT', 1,
                             'Fail Count :'
                             || l_fail_count
                             || '. L_MAX_NUM_RETRY'
                             || l_max_num_retry);

    if ( l_fail_count < l_max_num_retry ) then    
        --Generate JSON 
        begin
            select
                json_object(
                    'HALO_message' value
                        json_object(
                            'MEDDRA_QUERIES_CONTENT' value(
                                select
                                    json_object(
                                        'MASTER_ID' value nvl(gpm.master_id, 0),
                                                'MEDDRA_VERSION' value nvl(gpc.child_num_6, 0),
                                                'QUERY_CODE' value nvl(gpm.master_id, 0),
                                                'QUERY_NAME' value gpc.child_char255_2,-- GPC.CHILD_CHAR255_2
                                                'SOURCE_SYSTEM_REF' value gpm.source_system_ref,
                                                'QUERY_STATUS' value
                                            case
                                                when exists 
                                                        -- Determine the query status based on the workflow. This is somewhat hardcoded (based on the term RETIRE in the workflow name) because the automation is a custom automation only used for NVS and CVW..
                                                (
                                                    select
                                                        1
                                                    from
                                                             gom_process_master m
                                                        join gom_wf w on w.wf_id = m.master_wf_id
                                                                         and m.master_id = l_master_id
                                                                         and revision = l_revision
                                                                         and upper(wf_name) like 'RETIRE%'
                                                ) then
                                                    'D'
                                                else
                                                    'A'
                                            end,
                                                'QUERY_TYPE' value(
                                            select
                                                lv_charval1
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102840
                                                and lv_numval1 = gpc.child_num_9
                                        ),
                                                'QUERY_LEVEL' value nvl(gpc.child_num_3, 1),
                                                'QUERY_GROUP' value gpc.child_char255_17,
                                                -- TODO 'QUERY_GROUP' VALUE (Select SOC_NAME FROM meddra_soc_term where soc_code =  GPC.CHILD_CHAR255_17 and language_code = 'EN' and meddra_version = 26.1),
                                                'QUERY_SCOPE' value(
                                            select
                                                lv_charval3
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102874
                                                and lv_numval1 = gpc.child_num_11
                                        ),
                                                'QUERY_DESCRIPTION' value nvl(gpc.child_char4000_1, 'N/A'),
                                                'QUERY_SOURCE' value gpc.child_char4000_4,
                                                'QUERY_NOTE' value gpc.child_char4000_3,
                                                -- TODO 'QUERY_ALGORITHMIC' VALUE  GPC.CHILD_NUM_12,
                                                'QUERY_ALGORITHMIC' value(
                                            select
                                                lv_charval1
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102877
                                                and lv_numval1 = gpc.child_num_12
                                        ),
                                                'QUERY_ALGORITHM' value gpc.child_char255_15,
                                                'QUERY_PRODUCT_CODE' value(
                                            select
                                                lv_charval1
                                            from
                                                gom_lv
                                            where
                                                lv_refid in(102845, 102841)
                                                and lv_numval1 = gpc.child_num_10
                                        ),
                                                'QUERY_STANDARD_LABEL' value(
                                            select
                                                lv_charval1
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102841
                                                and lv_numval1 = gpc.child_num_8
                                        ),
                                                'QUERY_DICT_RELEASE_DATE' value to_char(gpc.child_date_2, 'DD:MM:YY HH24:MI:SS'),--GPC.CHILD_DATE_2,
                                                'QUERY_CRITICAL_EVENT' value gpc.child_num_17,
                                                'CREATED_DATE' value to_char(gpm.master_createtime, 'DD:MM:YY HH24:MI:SS'),
                                                'LAST_MODIFIED_DATE' value to_char(gpm.last_modified_date, 'DD:MM:YY HH24:MI:SS'),
                                                'QUERY_KANJI' value null,
                                                'MQ_DESC_KANJI' value null,
                                                'FREE_FLOAT_PT' value gpc.child_num_18,
                                                'REVISION' value gpm.revision,
                                                'CURRENT_REVISION' value gpm.current_revision,
                                                'CONTENT' value(
                                            select
                                                json_arrayagg(
                                                    json_object(
                                                        'MEDDRA_VERSION' value nvl(gpc.child_num_6, 0),
                                                                'MQ_CODE' value tlxc.collection_id,
                                                                'TERM_CODE' value nvl(tlxc.code, 0),
                                                                'TERM_NAME' value tlxc.term_name,
                                                                'TERM_LEVEL' value decode(tlxc.term_level, 'SMQ', 'MQ', 'NMQ', 'MQ',
                                                                                          'CMQ', 'MQ', tlxc.term_level),-- DECODE(TLXC.TERM_LEVEL,'MQ',0,'SOC',1,'HLGT',2,'HLT',3,'PT',4,'LLT',5,5),
                                                                'SELECTION_TYPE' value tlxc.selection_type,
                                                                'TERM_SCOPE' value nvl(tlxc.scope, 0),
                                                                'TERM_CATEGORY' value tlxc.category,--DECODE(TLXC.CATEGORY,1,'C',2,'D','N'), 
                                                                'TERM_WEIGHT' value nvl(tlxc.weight, 0),
                                                                'REVISION' value tlxc.collection_revision,
                                                                'LAST_MODIFIED_DATE' value to_char(tlxc.last_modified_date, 'DD:MM:YY HH24:MI:SS'
                                                                )--TLXC.LAST_MODIFIED_DATE
                                                    returning clob)
                                                format json returning clob)
                                            from
                                                term_level_x_collection tlxc
                                            where
                                                    tlxc.collection_id = gpm.master_id
                                                and tlxc.collection_revision = gpm.revision
                                        )
                                    format json returning clob)
                                from
                                    gom_process_master gpm,
                                    gom_process_child  gpc
                                where
                                        gpm.master_id = l_master_id
                                    and gpm.revision = l_revision
                                    and gpm.master_id = gpc.child_id
                                    and gpm.revision = gpc.child_revision
                                    and gpc.page_id = 291
                            )
                        returning clob)
                    format json
                returning clob)
            into l_json_object
            from
                dual;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'ERROR: Unable to generate JSON. Master_id = '
                               || l_master_id
                               || '. Please contact administrator.',
                    p_pending_jobs => 0
                );

                halo_db_logger.write_log('MedDRA QUERY',
                                         'HALO',
                                         'GOM_PUSH_MQ_CONTENT',
                                         'GOM_PUSH_MQ_CONTENT',
                                         4,
                                         'ERROR: Unable to generate JSON. Master_id =  '
                                         || l_master_id
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

                raise;
        end;
--        -- below log block can be removed this is for testing purpose.
--        --**************************
--        
--        HALO_DB_LOGGER.WRITE_LOG('MedDRA QUERY', 'HALO', 'GOM_PUSH_MQ_CONTENT', 'GOM_PUSH_MQ_CONTENT', 1,
--                                        ' DEBUG: L_API_KEY_NAME:'|| L_API_KEY_NAME
--                                        || ', L_API_KEY:' ||L_API_KEY
--                                        || ',L_API_AUTH_NAME:'||L_API_AUTH_NAME
--                                        || ',L_API_AUTH:'||L_API_AUTH
--                                        || ', L_API:'||L_API);
--        
--        --***************************
        --Pass the JSON to API
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json; charset=utf-8';
        apex_web_service.g_request_headers(2).name := l_api_key_name;
        apex_web_service.g_request_headers(2).value := l_api_key;
        --APEX_WEB_SERVICE.G_REQUEST_HEADERS(3).NAME := L_API_AUTH_NAME;
        --APEX_WEB_SERVICE.G_REQUEST_HEADERS(3).VALUE := L_API_AUTH;
        begin
            l_response := apex_web_service.make_rest_request(
                p_url         => l_api,
                p_body        => l_json_object,
                p_http_method => 'POST'
            );

            halo_db_logger.write_log('MedDRA QUERY', 'HALO', 'GOM_PUSH_MQ_CONTENT', 'GOM_PUSH_MQ_CONTENT', 1,
                                     'Master_id = '
                                     || l_master_id
                                     || '. L_RESPONSE: '
                                     || l_response);

            if apex_web_service.g_status_code not in ( 200, 202 ) then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'ERROR: Unable to send JSON to target API. Master_id = '
                               || l_master_id
                               || '. Please contact administrator.',
                    p_pending_jobs => 0
                );

                halo_db_logger.write_log('MedDRA QUERY',
                                         'HALO',
                                         'GOM_PUSH_MQ_CONTENT',
                                         'GOM_PUSH_MQ_CONTENT',
                                         4,
                                         'ERROR: Failed to insert data into target table. Master_id =  '
                                         || l_master_id
                                         || '. Please contact administrator.'
                                         || l_response
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

                raise api_invoked_failed_exp;
            else
                mq_failed_pushing := 1;
            end if;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'ERROR: Unable to send JSON to target API. '
                               || l_response
                               || '. Please contact administrator.',
                    p_pending_jobs => 0
                );

                halo_db_logger.write_log('MedDRA QUERY',
                                         'HALO',
                                         'GOM_PUSH_MQ_CONTENT',
                                         'GOM_PUSH_MQ_CONTENT',
                                         4,
                                         'ERROR: Unable to send JSON to target API. Master_id =  '
                                         || l_master_id
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace()
                                         || '. '
                                         || l_response);

                raise api_invoked_failed_exp;
        end;

        if ( mq_failed_pushing = 1 ) then
            begin
                gom_complete_wf_step_bot(p_wf_task_instance_id);
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'INFO: Successful. Master_id = ' || l_master_id,
                    p_pending_jobs => 0
                );

                begin
                         --FOR SUCCESS ENTRY
                    l_queue_id := mq_queue_seq.nextval;
                    insert into gom_cvw_export_status_queue (
                        queue_id,
                        master_id,
                        revision,
                        status
                    ) values ( l_queue_id,
                               l_master_id,
                               l_revision,
                               1 );

                    commit;
                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_wf_task_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Unable to insert record in GOM_CVW_EXPORT_STATUS_QUEUE table.',
                            p_pending_jobs => 0
                        );

                        halo_db_logger.write_log('MedDRA QUERY',
                                                 'HALO',
                                                 'JUNO SUBMIT ICSR',
                                                 'GOM_SUBMIT_ICSR_TO_JUNO',
                                                 4,
                                                 'UNABLE TO CREATE ENTRY IN MQ_QUEUE_SEQ. Error: '
                                                 || sqlerrm
                                                 || chr(13)
                                                 || chr(10)
                                                 || dbms_utility.format_error_backtrace());

                end;

                halo_db_logger.write_log('MedDRA QUERY', 'HALO', 'GOM_PUSH_MQ_CONTENT', 'GOM_PUSH_MQ_CONTENT', 1,
                                         'Successful. Master_id =  ' || l_master_id);

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'ERROR: Unable to complete workflow task. Please contact Administrator.',
                        p_pending_jobs => 0
                    );

                    v_errorstring := 'ERROR: Could not get next workflow task id.'
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('MedDRA QUERY', 'HALO', 'GOM_PUSH_MQ_CONTENT', 'GOM_PUSH_MQ_CONTENT', 4,
                                             v_errorstring);
                    raise;
            end;
        end if;

    else -- IF MAX RETRY IS REACHED THEN DONT COMPLETE THE TASK, AND LET IT BE IN THE AUTOMATOR TASK FOR BULK PROCESS WHEN THE ISSUE FIXED.FOR BULK PROCESSING DELETE RECORDS FROM GOM_CVW_EXPORT_STATUS_QUEUE FOR GIVEN MASTER ID AND REVISION
        select
            count(*)
        into mq_stop_processing_flag
        from
            gom_cvw_export_status_queue
        where
                master_id = l_master_id
            and revision = l_revision
            and status = - 1;

        if ( mq_stop_processing_flag = 0 ) then
            begin
                --GOM_COMPLETE_WF_STEP_BOT(P_WF_TASK_INSTANCE_ID);
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Even after maximum number of rety, MQ was not successfully exported outside HALO for Master_id = ' || l_master_id
                    ,
                    p_pending_jobs => 0
                );

                begin
                         --FOR FAIL ENTRY
                    l_queue_id := mq_queue_seq.nextval;
                    insert into gom_cvw_export_status_queue (
                        queue_id,
                        master_id,
                        revision,
                        status
                    ) values ( l_queue_id,
                               l_master_id,
                               l_revision,
                               - 1 );

                    commit;
                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_wf_task_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Unable to insert record in GOM_CVW_EXPORT_STATUS_QUEUE table.',
                            p_pending_jobs => 0
                        );

                        halo_db_logger.write_log('MedDRA QUERY',
                                                 'HALO',
                                                 'JUNO SUBMIT ICSR',
                                                 'GOM_SUBMIT_ICSR_TO_JUNO',
                                                 4,
                                                 'UNABLE TO CREATE ENTRY IN MQ_QUEUE_SEQ. Error: '
                                                 || sqlerrm
                                                 || chr(13)
                                                 || chr(10)
                                                 || dbms_utility.format_error_backtrace());

                end;

                halo_db_logger.write_log('MedDRA QUERY', 'HALO', 'GOM_PUSH_MQ_CONTENT', 'GOM_PUSH_MQ_CONTENT', 4,
                                         'Even after maximum number of rety, MQ was not successfully exported outside HALO for Master_id = ' || l_master_id
                                         );

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'ERROR: Unable to complete workflow task, after maximum retry. Please contact Administrator.'
                        ,
                        p_pending_jobs => 0
                    );

                    v_errorstring := 'ERROR: Unable to complete workflow task after max retry.'
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('MedDRA QUERY', 'HALO', 'GOM_PUSH_MQ_CONTENT', 'GOM_PUSH_MQ_CONTENT', 4,
                                             v_errorstring);
                    raise;
            end;

        end if;

    end if;

exception
    when api_invoked_failed_exp then
        begin
             --FOR fail ENTRY
            l_queue_id := mq_queue_seq.nextval;
            insert into gom_cvw_export_status_queue (
                queue_id,
                master_id,
                revision,
                status
            ) values ( l_queue_id,
                       l_master_id,
                       l_revision,
                       0 );

            commit;
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Unable to insert record in GOM_CVW_EXPORT_STATUS_QUEUE table.',
                    p_pending_jobs => 0
                );

                halo_db_logger.write_log('MedDRA QUERY',
                                         'HALO',
                                         'JUNO SUBMIT ICSR',
                                         'GOM_SUBMIT_ICSR_TO_JUNO',
                                         4,
                                         'UNABLE TO CREATE ENTRY IN MQ_QUEUE_SEQ. Error: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());

        end;

        halo_db_logger.write_log('MedDRA QUERY',
                                 'HALO',
                                 'GOM_PUSH_MQ_CONTENT',
                                 'GOM_PUSH_MQ_CONTENT',
                                 4,
                                 'Invocation failed' || dbms_utility.format_error_backtrace());

    when others then
        halo_db_logger.write_log('MedDRA QUERY',
                                 'HALO',
                                 'GOM_PUSH_MQ_CONTENT',
                                 'GOM_PUSH_MQ_CONTENT',
                                 4,
                                 'ERROR: Unknown error occurred. Master_id =  '
                                 || l_master_id
                                 || '. Please contact administrator.'
                                 || substr(sqlerrm, 1, 1000)
                                 || '. '
                                 || dbms_utility.format_error_backtrace());
end;
/

