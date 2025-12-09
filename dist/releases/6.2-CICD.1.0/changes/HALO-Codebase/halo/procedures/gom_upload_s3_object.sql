-- liquibase formatted sql
-- changeset HALO:1764246554714 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_upload_s3_object.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_upload_s3_object.sql:null:2b536da8a69e164648b9ca7155c0328fcb7d2de9:create

create or replace procedure halo.gom_upload_s3_object (
    gom_blob_id in number,
    folder      in varchar2,
    bucket      in varchar2 default null
) is ------------------------------------------------ 
-- Purpose:           This procedure uploads files from the database (gom_blobs) to AWS S3 
-- Input/Output:      gom_blob_id: ID of the file (references the table gom_blobs) 
--                    folder: target S3 folder   
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0, Added support for custom bucket (PSP) HALO 2.3   
------------------------------------------------  
    v_filename varchar2(4000);
    v_blob     blob;
begin
    begin 
         -- Load blob     
        select
            attachment,
            filename
        into
            v_blob,
            v_filename
        from
            gom_blobs
        where
            id = gom_blob_id;

    exception
        when no_data_found then
            raise;
    end;

    gom_upload_s3_object_blob(v_blob, v_filename, folder, bucket);
exception
    when others then
        gom_write_log('ERROR: Upload of '
                      || v_filename
                      || ' to folder '
                      || folder
                      || ' failed! ' || substr(sqlerrm, 1, 2000));
end;
/

