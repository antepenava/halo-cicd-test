-- liquibase formatted sql
-- changeset HALODB:1764329740408 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_attachment_delete_s3.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_attachment_delete_s3.sql:null:f49b81b11efb02d517b0a96a5c494d36a000995b:create

create or replace editionable trigger halodb.trg_gom_attachment_delete_s3 after
    delete on halodb.gom_attachment
    for each row
begin
    if :new.object_store_ref_key is not null then
        halo.gom_delete_s3_object(:old.object_store_ref_key);
    end if;
end;
/

alter trigger halodb.trg_gom_attachment_delete_s3 enable;

