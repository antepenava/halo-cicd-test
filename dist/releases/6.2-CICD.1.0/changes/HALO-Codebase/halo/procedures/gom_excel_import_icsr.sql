-- liquibase formatted sql
-- changeset HALO:1764246484047 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_excel_import_icsr.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_excel_import_icsr.sql:null:ee0f8e06fea6bec8ae3d186e91a2483aa33542cb:create

create or replace procedure halo.gom_excel_import_icsr (
    p_wf_task_instance_id in number
) as
   ------------------------------------------------
   -- Purpose: This procedure extracts data from structured Excel and then creates ICSR from it.
   ------------------------------------------------

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision                number := gom_current_prec_revision(l_master_id);
    l_object_store_ref_key    gom_attachment.object_store_ref_key%type;
    excel_pre_signed_url      varchar2(4000);
    v_errorstring             varchar2(4000);
    l_api                     varchar2(4000) := 'http://ec2-3-252-187-161.eu-west-1.compute.amazonaws.com:8000/api/excelicsr';  -- Make sure to initialize this with the appropriate API endpoint
    l_api_key                 varchar2(1000) := '';
    v_master_id               number;
    l_requestbody             clob;
    l_response                clob;
    v_presigned_url_list      clob;
    v_presigned_filename_list clob;
begin
    -- Fetch the object store reference key for the Excel file
    select
        object_store_ref_key as l_object_store_ref_key
    into l_object_store_ref_key
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and upper(filename) like '%.XLSX%';

    gom_write_log('ERROR: GOM_EXCEL_IMPORT_ICSR - Error: '
                  || 'object_store_ref_key: ' || l_object_store_ref_key); 

    -- Generate pre-signed URL for the Excel file
    excel_pre_signed_url := gom_s3_presigned_url(l_object_store_ref_key);

    -- Prepare the JSON payload
    select
        json_object(
            'parent_master_id' value l_master_id,
            'presigned_url' value excel_pre_signed_url
        format json,
            'excel_type' value 2
        )
    into l_requestbody
    from
        dual;

    -- Set request headers
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    begin 
        -- Make the REST request
        l_response := apex_web_service.make_rest_request(
            p_url         => l_api,
            p_body        => l_requestbody,
            p_http_method => 'POST'
        );

        -- Check the response status code
        if apex_web_service.g_status_code not in ( 200, 202 ) then  
            -- Log the error
            gom_write_log('ERROR: GOM_EXCEL_IMPORT_ICSR - Error: '
                          || l_response
                          || '. Payload: ' || l_requestbody);
            return;
        end if;

        dbms_output.put_line(substr(l_response, 1000));
       -- Process each case in batch
        for case_rec in (
            select
                icsr_data
            from
                json_table ( to_clob(l_response), '$[*]'
                    columns (
                        icsr_data clob format json path '$.ICSR_DATA'
                    )
                )
        ) loop
            -- Call procedure for each case
            gom_e2br3_icsr_data_insert_call(
                p_json_text               => case_rec.icsr_data,
                p_new_master_id           => v_master_id,
                p_presigned_url_list      => v_presigned_url_list,
                p_presigned_filename_list => v_presigned_filename_list
            );

            update gom_process_master
            set
                master_parent_id = l_master_id
            where
                master_id = v_master_id;

        end loop;

        gom_write_log('ERROR: GOM_EXCEL_IMPORT_ICSR - Error: .p_json_text '
                      || 
                   -- DBMS_LOB.SUBSTR(ICSR_DATA, 4000, 1) || 
                       '. MASTER_ID: '
                      || v_master_id
                      || '. presigned_url_list: '
                      || v_presigned_url_list
                      || '. presigned_filename_list: ' || v_presigned_filename_list);

    exception
        when others then 
        -- Handle any exceptions, log the error, and update task notes
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'GOM_EXCEL_IMPORT_ICSR ' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;

end gom_excel_import_icsr;
/

