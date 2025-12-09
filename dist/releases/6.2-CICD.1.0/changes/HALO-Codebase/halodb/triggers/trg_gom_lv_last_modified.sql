-- liquibase formatted sql
-- changeset HALODB:1764329803538 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_last_modified.sql:null:683474196f72307ce860dd8b302f351877ecb482:create

create or replace editionable trigger halodb.trg_gom_lv_last_modified before
    insert or update on halodb.gom_lv
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_lv_last_modified enable;

