-- liquibase formatted sql
-- changeset HALODB:1764329785784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_7_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_7_r_last_modified.sql:null:50fad85c7656e890ed5e9e936d2b439b10dab3ed:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_7_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_7_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_7_r_last_modified enable;

