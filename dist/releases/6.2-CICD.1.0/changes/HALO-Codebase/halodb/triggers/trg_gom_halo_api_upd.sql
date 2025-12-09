-- liquibase formatted sql
-- changeset HALODB:1764329802191 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_halo_api_upd.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_halo_api_upd.sql:null:2bd5d6f788e095c10d25da4c09c8ed80d63ffca3:create

create or replace editionable trigger halodb.trg_gom_halo_api_upd before
    update on halodb.gom_halo_api
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_halo_api_upd enable;

