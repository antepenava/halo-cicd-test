-- liquibase formatted sql
-- changeset HALODB:1764329815738 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_product_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_product_last_modified.sql:null:cf38bd7d00f493c97ae9a799ea0834dddb74fcf3:create

create or replace editionable trigger halodb.trg_gom_rms_x_product_last_modified before
    insert or update on halodb.gom_rms_x_product
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rms_x_product_last_modified enable;

