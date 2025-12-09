-- liquibase formatted sql
-- changeset HALO:1764324918258 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_folder.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_folder.sql:null:7169620b91b16b7199f0c18ebbdccf428584e553:create

create or replace procedure halo.gom_create_folder (
    p_master_id            in number,
    p_revision             in number,
    p_object_store_ref_key in varchar2
) is  
------------------------------------------------  
-- Purpose:           This procedure uploads a folder object to AWS S3 and creates a record in the general attachment metadata-table 
-- Input/Output:       
-- Changes:            1.0 2021-08-26, Created (PSP)  
------------------------------------------------   

begin 
 
 -- Add to s3 storage 
    begin
        gom_create_s3_folder(p_object_store_ref_key);
    exception
        when others then
            gom_write_log('ERROR: GOM_CREATE_FOLDER - error during upload to s3 - ' || sqlerrm);
            return;
    end;

    insert into gom_attachment (
        id,
        master_id,
        revision,
        object_store_ref_key,
        filename,
        title,
        description,
        author,
        comments,
        related_narrative
    ) values ( gom_attachments_seq.nextval,
               p_master_id,
               p_revision,
               p_object_store_ref_key || '/',
               null,
               null,
               null,
               null,
               null,
               null );

exception
    when others then
        gom_write_log('ERROR: GOM_CREATE_FOLDER - general error - ' || sqlerrm);
end;
/

