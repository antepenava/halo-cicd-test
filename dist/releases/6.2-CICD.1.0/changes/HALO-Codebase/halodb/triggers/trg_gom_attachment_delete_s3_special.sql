-- liquibase formatted sql
-- changeset HALODB:1764329740501 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_attachment_delete_s3_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_attachment_delete_s3_special.sql:null:99b1de0eeff5affb5bdad77f2cc616a134f728ee:create

create or replace editionable trigger halodb.trg_gom_attachment_delete_s3_special after
    delete on halodb.gom_attachment
    for each row
begin
    if :old.object_store_ref_key is not null then
        halo.gom_delete_s3_object(:old.object_store_ref_key);
    end if;
exception
    when others then
        null; /* HLP-4658 If errors cleanup up the storage the trigger should not block the deletion from gom_attachment */
end;
/

alter trigger halodb.trg_gom_attachment_delete_s3_special enable;

