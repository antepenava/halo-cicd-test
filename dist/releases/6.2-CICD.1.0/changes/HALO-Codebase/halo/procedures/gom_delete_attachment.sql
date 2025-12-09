-- liquibase formatted sql
-- changeset HALO:1764324923727 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_delete_attachment.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_delete_attachment.sql:null:81539b89ce1f46a8a7faebda4fc3f438374c7ed6:create

create or replace procedure halo.gom_delete_attachment (
    p_object_store_ref_key in varchar2
) is  
------------------------------------------------  
-- Purpose:           This procedure deletes files from AWS S3 and from the attachment metadata table 
-- Input/Output:       
-- Changes:            1.0 2021-08-26, Created (PSP)  
------------------------------------------------   

begin
    delete from gom_attachment
    where
        object_store_ref_key = p_object_store_ref_key; 
    
   -- OBS: The following is managed by a trigger: 
   -- GOM_DELETE_S3_OBJECT(P_OBJECT_STORE_REF_KEY); 
exception
    when others then
        gom_write_log('ERROR: GOM_DELETE_ATTACHMENT - general error - ' || sqlerrm);
end;
/

