-- liquibase formatted sql
-- changeset HALODB:1764329787605 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_9_i_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_9_i_last_modified.sql:null:ada54185ad2a90442a50ccc9a6049b7c92489996:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_9_i_last_modified before
    insert or update on halodb.gom_e2br3_g_k_9_i
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_9_i_last_modified enable;

