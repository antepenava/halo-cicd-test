-- liquibase formatted sql
-- changeset HALODB:1764329812207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_product_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_product_last_modified.sql:null:1f267b3317592e17746e43222f2b172f6bb497b3:create

create or replace editionable trigger halodb.trg_gom_process_master_x_product_last_modified before
    insert or update on halodb.gom_process_master_x_product
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_product_last_modified enable;

