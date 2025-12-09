-- liquibase formatted sql
-- changeset HALODB:1764329802367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_halo_entities_upd.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_halo_entities_upd.sql:null:ed0e4c2463f5e664170bf3dc3bbf03b4977c290c:create

create or replace editionable trigger halodb.trg_gom_halo_entities_upd before
    update on halodb.gom_halo_entities
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_halo_entities_upd enable;

