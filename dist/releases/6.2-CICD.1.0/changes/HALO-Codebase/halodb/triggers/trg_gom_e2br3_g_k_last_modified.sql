-- liquibase formatted sql
-- changeset HALODB:1764329799273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_last_modified.sql:null:c0895a7489fea3fa542370e51041759084aae706:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_last_modified before
    insert or update on halodb.gom_e2br3_g_k
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_last_modified enable;

