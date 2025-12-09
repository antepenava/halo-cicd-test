-- liquibase formatted sql
-- changeset HALO:1764246555100 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_upload_s3_template.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_upload_s3_template.sql:null:3b02049d6ff2b4264b4fe009df3d9b0506b7fc94:create

create or replace procedure halo.gom_upload_s3_template (
    p_gom_blob                in blob,
    p_filename                in varchar2,
    p_process_record_id       in number,
    p_process_record_revision in number
) is ------------------------------------------------  
-- Purpose:           This procedure uploads a HALO document template to AWS S3 - location is based on the provided record information  
-- Input/Output:      p_gom_blob_id: BLOB (document) to upload  
--                    p_filename: name of the template to upload  
--                    p_process_record_id: Process record ID (this is used to determine the upload folder)  
--                    p_process_record_revision: Process record ID revision  
-- Version:            1.0, 2018-12-13  
-- Changes:            1.0, Created (PSP)  
--                     2.0 2020-07-30(PSP): AWS_URL_ENCODE removed (obsolete) - HALO 2.2.6  
--                     3.0 2021-08-28 PSP: Updated to use GOM_ADD_ATTACHMENT to upload to HALO, JIRA HAL-37 
------------------------------------------------   
    v_folder varchar2(4000);
    l_id     number;
begin      
    -- Get S3 folder name  
    v_folder := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                || '/'
                || get_unique_key(p_process_record_id, p_process_record_revision)
                || '/';

    gom_add_attachment(
        p_master_id            => p_process_record_id,
        p_revision             => p_process_record_revision,
        p_object_store_ref_key => v_folder || p_filename,
        p_filename             => p_filename,
        p_title                => p_filename,
        p_description          => null,
        p_author               => 'SYSTEM',
        p_comments             => 'Generated from HALO',
        p_related_narrative    => null,
        p_blob                 => p_gom_blob,
        p_id                   => l_id
    );

end;
/

