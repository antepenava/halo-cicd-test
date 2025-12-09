-- liquibase formatted sql
-- changeset HALODB:1764329813692 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rca_capa_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rca_capa_last_modified.sql:null:de5373f1337263c56c1ac62993a1ea86e9e5380c:create

create or replace editionable trigger halodb.trg_gom_rca_capa_last_modified before
    insert or update on halodb.gom_rca_capa
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rca_capa_last_modified enable;

