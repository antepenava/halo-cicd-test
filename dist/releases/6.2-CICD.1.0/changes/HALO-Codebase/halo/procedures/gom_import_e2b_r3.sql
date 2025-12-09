-- liquibase formatted sql
-- changeset HALO:1764246494054 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_import_e2b_r3.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_import_e2b_r3.sql:null:e13c360bdf31e12b7ac9a58d2826e4d41ac30d48:create

create or replace procedure halo.gom_import_e2b_r3 (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            This automator imports R3 XML files from the attachment of the record where the automator runs (i.e ICSR intake).
--                     The procedure should be made available via the automation framework.
--                     Logic: 
--                              1. Loop through all attached XML files
--                              2. Create a presigned URL and parse via the R3 > JSON conversion API (configured in System configuration > 'R3 > JSON Converter', 'URL')
--                              3. Send the parsed JSON to the JSON Import procedure to create an ICSR
--                              4. Log errors if they occur during any step of processing (logged in the normal application log)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2021-06-01 Created (PSP) 
--                     2.0, 2021-08-26 PSP, Updated to avoid creation of new records - instead ICSR forms are added to the existing record where the automator runs.
--                     3.0, 2021-08-31 PSP, JIRA HAL-37, Updated to align with E2B R3 API insert procedures 
--                     4.0, 2021-12-16 PSP, Updated to avoid stop and do nothing in FU scenarios (not supported)
--                     5.0, 2022-04-20 PSP, Changed DML type to UPDATE
--                     6.0, 2022-04-22 PSP, Updated content-type of request from json to plain/text JIRA HLP-1042
--                     7.0, 2022-10-08 PSP, Added p_wf_task_id in call to create E2B https://insife.atlassian.net/browse/HLP-2372
--                     8,0, 2024-05-25 CSP, Added support for receiving a presigned URL containing the case data.
--                     9,0, 2024-11-06 GK, Added for the procedure to add to notes it failed when API returns Internal server error
--                     10.0,2025-02-24 LS, Added variable l_current_task_id
------------------------------------------------  

    l_master_id               number := gom_get_instance_master_id(p_instance_id);
    l_revision                number := gom_current_prec_revision(l_master_id);
    l_binarydoc               blob;
    l_json_doc                clob;
    l_new_master_id           number;
    l_error                   clob;
    l_processed               number := 0;
    l_presigned_url_list      clob;
    l_presigned_filename_list clob;
    l_url                     varchar2(4000) := gom_get_common_profile_value('R3 > JSON Converter', 'URL');
    l_api_key                 varchar2(4000) := gom_decrypt(gom_get_common_profile_value('R3 > JSON Converter', 'API Key'));
    l_exists                  number;
    v_json_presigned_url      clob;
    l_current_task_id         number := gom_wf_current_task_id(gom_get_instance_master_id(p_instance_id));
    type cur_typ is ref cursor;
    c                         cur_typ;
    cursor l_files is
    select
        key
    from
        (
            select
                gom_s3_presigned_url(xt."Key", 1) key
            from
                gom_process_master,
                xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                'ListBucketResult/Contents'
                        passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER'
                        )
                                                                           || '/'
                                                                           || get_unique_key(l_master_id, l_revision) || '/')) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
            where
                ( master_id = l_master_id )
                and nvl(master_deactivated, 0) = 0
                and ( instr(
                    upper(xt."Key"),
                    '.XML'
                ) > 0 )
                and current_revision = 1
                and rownum = 1
        );

begin
    select
        count(1)
    into l_exists
    from
        gom_e2br3_c
    where
            master_id = l_master_id
        and revision = l_revision;

    if l_exists = 0 then
        dbms_lob.createtemporary(l_json_doc, false);
        for att in l_files loop
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'x-api-key';
            apex_web_service.g_request_headers(1).value := l_api_key;
            apex_web_service.g_request_headers(2).name := 'Content-Type';
            apex_web_service.g_request_headers(2).value := 'text/plain';
            l_json_doc := apex_web_service.make_rest_request(
                p_url         => l_url,
                p_body        => '"'
                          || att.key
                          || '"',
                p_http_method => 'POST'
            );

            if l_json_doc is not null then
                if l_json_doc = to_clob('{"message": "Internal server error"}') then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => 'R3 Import (auto): attachment failed to processed due to Internal server error on API',
                        p_pending_jobs => null
                    );

                    dbms_lob.freetemporary(l_json_doc);
                    gom_write_log('ERROR: GOM_IMPORT_E2B_R3 - Error processesing record '
                                  || l_master_id
                                  || ', attachment failed to processed due to Internal server error on API ' || l_url);
                    update gom_wf_task_instance
                    set
                        wf_flag_task_step = 1,
                        wf_task_instance_notes = 'R3 Import (auto): attachment failed to get processed due to Internal server error on API'
                    where
                        wf_task_instance_id = p_instance_id;

                    goto proc_end;
                else
                    if dbms_lob.instr(l_json_doc, 'jsonPresignedUrl') > 0 then
                        begin
                            with json as (
                                select
                                    l_json_doc
                                from
                                    dual
                            )
                            select
                                jt."jsonPresignedUrl"
                            into v_json_presigned_url
                            from
                                json so,
                                json_table ( so.l_json_doc, '$'
                                        columns (
                                            "jsonPresignedUrl" path '$.icsrFile.jsonPresignedUrl'
                                        )
                                    )
                                as jt;

                        end;

                        apex_web_service.g_request_headers.delete();
                        l_json_doc := apex_web_service.make_rest_request(
                            p_url         => v_json_presigned_url,
                            p_http_method => 'GET'
                        );
                    end if;

                    if l_json_doc = to_clob('{"message": "Internal server error"}') then
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => 'R3 Import (auto): attachment failed to processed due to Internal server error on API',
                            p_pending_jobs => null
                        );

                        dbms_lob.freetemporary(l_json_doc);
                        gom_write_log('ERROR: GOM_IMPORT_E2B_R3 - Error processesing record '
                                      || l_master_id
                                      || ', attachment failed to processed due to Internal server error on API ' || v_json_presigned_url
                                      );
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'R3 Import (auto): attachment failed to get processed due to Internal server error on API'
                        where
                            wf_task_instance_id = p_instance_id;

                        goto proc_end;
                    else
                        gom_e2br3_icsr_data_insert(
                            p_json_text               => l_json_doc,
                            p_master_id               => l_master_id,
                            p_revision                => l_revision,
                            p_dml_type                => 'UPDATE',
                            p_new_master_id           => l_new_master_id,
                            p_presigned_url_list      => l_presigned_url_list,
                            p_presigned_filename_list => l_presigned_filename_list,
                            p_wf_task_id              => l_current_task_id
                        );

                        l_processed := l_processed + 1;
                    end if;

                end if;
            end if;

        end loop;  
                -- Complete step when we have actually processed a file - otherwise stay on the step
        if l_processed > 0 then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'R3 Import (auto): '
                           || l_processed
                           || ' attachment processed',
                p_pending_jobs => null
            );

            gom_complete_wf_step_bot(p_instance_id);
        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'R3 Import (auto): Please make sure, that a valid E2B is attached',
                p_pending_jobs => null
            );
        end if;

        dbms_lob.freetemporary(l_json_doc);
    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'R3 Import (auto): The record already contains E2B R3 data - this loader do not support FU import',
            p_pending_jobs => null
        );
    end if;

    << proc_end >> null;
exception
    when others then
        gom_write_log('ERROR: GOM_IMPORT_E2B_R3 - Error processesing record '
                      || l_master_id
                      || ' ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'R3 Import (auto): ' || l_error
        where
            wf_task_instance_id = p_instance_id;

end;
/

