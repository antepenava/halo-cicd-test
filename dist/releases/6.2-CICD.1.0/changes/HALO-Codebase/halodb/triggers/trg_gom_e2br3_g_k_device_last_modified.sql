-- liquibase formatted sql
-- changeset HALODB:1764329799193 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_device_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_device_last_modified.sql:null:5f0fce828ee13035e2a3ea7b4355ec12862a4f86:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_device_last_modified before
    insert or update on halodb.gom_e2br3_g_k_device
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_device_last_modified enable;

