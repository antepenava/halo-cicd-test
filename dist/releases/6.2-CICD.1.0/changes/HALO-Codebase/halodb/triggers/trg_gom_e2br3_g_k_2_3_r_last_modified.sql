-- liquibase formatted sql
-- changeset HALODB:1764329782845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_2_3_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_2_3_r_last_modified.sql:null:d46643b9621eb20e999cfeb6cb8264e02ecf412a:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_2_3_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_2_3_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_2_3_r_last_modified enable;

