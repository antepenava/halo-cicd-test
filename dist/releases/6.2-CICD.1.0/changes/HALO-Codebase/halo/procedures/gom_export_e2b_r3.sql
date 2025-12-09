-- liquibase formatted sql
-- changeset HALO:1764246484350 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_export_e2b_r3.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_export_e2b_r3.sql:null:89a17cb074b00595336a5af497da12499074da62:create

create or replace procedure halo.gom_export_e2b_r3 (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            This automator exports R3 XML files from the attachment of the record where the automator runs (i.e ICSR intake).
--                     The procedure should be made available via the automation framework.
--                     Logic: 
--                              1. Loop through all attached XML files
--                              2. Download the file and send to the Import API (configured in System configuration > 'R3 > Export module', 'URL')
--                              3. Log errors if they occur during any step of processing (logged in the normal application log)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2021-08-31 Created (PSP) 
--                     
------------------------------------------------  

    l_master_id number := gom_get_instance_master_id(p_instance_id);
    l_revision  number := gom_current_prec_revision(l_master_id);
    l_binarydoc blob;
    l_error     clob;
    l_response  clob;
    l_processed number := 0;
    l_url       varchar2(4000) := gom_get_common_profile_value('R3 > Export module', 'URL');
    type cur_typ is ref cursor;
    c           cur_typ;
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
        );

begin
    for att in l_files loop
        l_binarydoc := gom_download_url_object_blob(att.key);
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'x-api-key';
        apex_web_service.g_request_headers(1).value := gom_decrypt(gom_get_common_profile_value('R3 > Export module', 'API Key'));

        apex_web_service.g_request_headers(2).name := 'Content-Type';
        apex_web_service.g_request_headers(2).value := 'application/octet-stream';
        l_response := apex_web_service.make_rest_request(
            p_url         => l_url,
            p_body        => apex_web_service.blob2clobbase64(l_binarydoc),
            p_http_method => 'POST'
        );

        if apex_web_service.g_status_code = 200 then
            l_processed := l_processed + 1;
        else
            gom_write_log('ERROR: GOM_EXPORT_E2B_R3: Processing ICSR transmission for '
                          || l_master_id
                          || ' failed. Response: '
                          || apex_web_service.g_status_code
                          || '. ' || l_response);
        end if;

    end loop;  
            -- Complete step when we have actually processed a file - otherwise stay on the step
    if l_processed > 0 then
        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'GOM_EXPORT_E2B_R3: '
                                     || l_processed
                                     || ' attachment(s) processed'
        where
            wf_task_instance_id = p_instance_id;

        gom_complete_wf_step_bot(p_instance_id);
    else
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_EXPORT_E2B_R3: Please make sure, that a valid E2B is attached'
        where
            wf_task_instance_id = p_instance_id;

    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_EXPORT_E2B_R3 - Error processesing record '
                      || l_master_id
                      || ' ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_EXPORT_E2B_R3: ' || l_error
        where
            wf_task_instance_id = p_instance_id;

end;
/

