-- liquibase formatted sql
-- changeset HALODB:1764329781604 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_10_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_10_r_last_modified.sql:null:5e359d026445ce3a8a59a9fb8a03ac95f4d877e8:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_10_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_10_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_10_r_last_modified enable;

