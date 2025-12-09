-- liquibase formatted sql
-- changeset HALO:1764324959552 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_report.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_report.sql:null:440da4cd69c13880f4e995e5ad1c8c64478ac3dd:create

create or replace procedure halo.gom_submit_report (
    p_instance_id  number default null,
    p_searchstring varchar2 default '.XML',
    p_master_id    number default null
) is
------------------------------------------------ 
-- Purpose:            Submits generated reports to the configured reporting destination (Reporting to) 
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
--                     p_searchString: search string to identify relevant files to submit (.XML or ACK.XML for acks only)
-- Changes:            1.0, 2020-08-10 Created (MHP) 
--                     2.0, 2021-12-13 Updated to call GOM_COMPLETE_WF_STEP_BOT
--                     2.1, 2021-12-14 Updated to improve readability of error messages (PSP)
--                     2.2, 2021-12-17 (PSP) Added call to central task note update function.
--                     2.3, 2022-05-23 (PSP) Updated to send out the file name instead of creating a full path in the outbound folder  
--                     2.4, 2023-03-19 (PSP) HLP-4110: Updated to support on-premise file storage
--                     3.0, 26-03-2023 PSP:  HLP-4378: Minor cleanup of variables
--                     4.0, 2023-05-30 PSP: Re-instated the filter from p_searchString (lost in HLP-4110) HLP-5222
--                     5.0, 2023-06-06 AJ: HLP-5183 p_searchString changed to upper
--					   6.0  13-06-2023 AJ: HLP-3221 Changed the proc to use master_id as well
--                     7.0, 06-03-2025 MG: CUST-1490,CUST-1534
------------------------------------------------  

    l_master_id               number;
    l_revision                number;
    l_binarydoc               blob;
    l_e2b_outfolder           varchar2(500) := gom_get_common_profile_value('S3 Gateway', 'OUTFOLDER');
    l_e2b_bucket              varchar2(500) := gom_get_common_profile_value('S3 Gateway', 'Bucket');
    l_base_url                varchar2(255) := gom_get_common_profile_value('On premise attachments', 'Base URL');
    l_error                   clob;
    l_no_of_reports           number := 0;
    l_submission_not_required number := 0;
    l_url                     varchar2(4000);
    cursor l_files is
    select
        object_store_ref_key key,
        filename
    from
        gom_attachment
    where
            master_id = l_master_id
        and instr(
            upper(object_store_ref_key),
            'XML'
        ) > 0
        and instr(
            upper(object_store_ref_key),
            upper(p_searchstring)
        ) > 0 -- file search string to identify relevant files
        and revision = l_revision
        and comments = 'Active submission'; --HLP-14070
begin
    if p_instance_id is not null then
        l_master_id := gom_get_instance_master_id(p_instance_id);
        l_revision := gom_current_prec_revision(l_master_id);
    else
        l_master_id := p_master_id;
        l_revision := gom_current_prec_revision(p_master_id);
    end if;

    begin
        select
            nvl(child_num_1, 0)
        into l_submission_not_required
        from
            gom_process_child
        where
                child_id = l_master_id
            and child_current_revision = 1;

    exception
        when others then
            l_submission_not_required := 0;
    end;

    if l_submission_not_required = 0 then
    
    -- Get attachments  
        if l_e2b_outfolder is null then
            l_error := 'No folder is configured for outgoing E2B files.';
        elsif
            l_e2b_bucket is null
            and l_base_url is null
        then
            l_error := 'No storage "Bucket" or base folder is configured for E2B files.';
        else -- All good 
            for e2b_file in l_files loop
                dbms_lob.createtemporary(l_binarydoc, false);
                begin 

                   -- Download report to submit 
                    if gom_get_common_profile_value('Attachments', 'Attachment storage type') = 'On premise' then    
                -- On prem storage
                        l_binarydoc := gom_download_url_object_blob(p_object_url => l_base_url
                                                                                    || '/'
                                                                                    || gom_get_common_profile_value('S3 INTEGRATION',
                                                                                    'S3_PROCESSREC_FOLDER')
                                                                                    || '/'
                                                                                    || get_unique_key(l_master_id)
                                                                                    || '/'
                                                                                    || e2b_file.filename);

                    else
                        l_url := gom_s3_presigned_url(p_object => e2b_file.key);
                        l_url := trim(both '"' from l_url);
                        l_binarydoc := gom_download_url_object_blob(p_object_url => l_url);
            
                -- S3 storage
                --   l_binarydoc := GOM_DOWNLOAD_S3_OBJECT_BLOB(p_object => e2b_file.key); 
                    end if;

                exception
                    when others then
                        l_error := 'Error downloading file from submission record' || e2b_file.key;
                        halo_db_logger.write_log(
                            p_modulename    => 'SUBMISSIONS',
                            p_username      => 'HALO',
                            p_packagename   => null,
                            p_procedurename => 'GOM_SUBMIT_REPORT',
                            p_loglevel      => 4,
                            p_text          => 'ERROR: GOM_SUBMIT_REPORT - '
                                      || l_error
                                      || ' - '
                                      || l_master_id
                                      || ' '
                                      || sqlerrm
                                      || dbms_utility.format_error_stack
                        );

                end;

                if l_binarydoc is not null then
                    begin
                        if gom_get_common_profile_value('Attachments', 'Attachment storage type') = 'On premise' then    
                        -- On premise / filesystem storage via API
                            gom_upload_on_prem_object_blob(
                                p_blobfile => l_binarydoc,
                                p_filename => e2b_file.filename,
                                p_folder   => l_e2b_outfolder || '/'
                            );

                        else
                            -- standard S3 storage
                            gom_upload_s3_object_blob(
                                p_blobfile   => l_binarydoc,
                                p_folder     => l_e2b_outfolder || '/',
                                p_filename   => e2b_file.filename,
                                p_bucketname => l_e2b_bucket
                            );
                        end if;

                    exception
                        when others then
                            l_error := 'Error Uploading file to E2B out folder';
                            halo_db_logger.write_log(
                                p_modulename    => 'SUBMISSIONS',
                                p_username      => 'HALO',
                                p_packagename   => null,
                                p_procedurename => 'GOM_SUBMIT_REPORT',
                                p_loglevel      => 4,
                                p_text          => 'ERROR: GOM_SUBMIT_REPORT - '
                                          || l_error
                                          || ' - '
                                          || l_master_id
                                          || ' '
                                          || sqlerrm
                            );

                    end;
                end if;

                l_no_of_reports := l_no_of_reports + 1;
            end loop;
        end if;

        if
            l_error is null
            and l_no_of_reports > 0
        then
            if p_instance_id is not null then
                gom_complete_wf_step_bot(p_instance_id);
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Auto-submit: Report(s) submitted successfully',
                    p_pending_jobs => null
                );

            end if; 
         -- Populate submission date
            update gom_process_child
            set
                child_date_1 = current_date
            where
                    child_id = l_master_id
                and child_current_revision = 1
                and page_id = 116;

        elsif l_error is not null then
            if p_instance_id is not null then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Auto-submit: ' || l_error,
                    p_pending_jobs => null
                );

            end if;
        elsif l_no_of_reports = 0 then
            if p_instance_id is not null then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Auto-submit: No reports to submit',
                    p_pending_jobs => null
                );

            end if;
        else
            if p_instance_id is not null then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Auto-submit: Report submission failed. See general error log for further details',
                    p_pending_jobs => null
                );

            end if;
        end if; 
     
     -- Submission not required
    else
        if p_instance_id is not null then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Auto-submit: Submission not required for ' || l_master_id,
                p_pending_jobs => null
            );

            gom_complete_wf_step_bot(p_instance_id);
        end if;
    end if;

exception
    when others then
        halo_db_logger.write_log(
            p_modulename    => 'SUBMISSIONS',
            p_username      => 'HALO',
            p_packagename   => null,
            p_procedurename => 'GOM_SUBMIT_REPORT',
            p_loglevel      => 4,
            p_text          => 'ERROR: GOM_SUBMIT_REPORT - Error processesing record '
                      || l_master_id
                      || ' '
                      || sqlerrm
        );
end;
/

