-- liquibase formatted sql
-- changeset HALODB:1764329784986 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_4_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_4_r_last_modified.sql:null:f235d7ed714ecb392ccd612c01791a132d1be58b:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_4_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_4_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_4_r_last_modified enable;

