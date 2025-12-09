-- liquibase formatted sql
-- changeset HALODB:1764329748218 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_similar_incidents_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_similar_incidents_last_modified.sql:null:126dd4122eba6abef38bf8d03c48baea7b7a2371:create

create or replace editionable trigger halodb.trg_gom_dev_similar_incidents_last_modified before
    insert or update on halodb.gom_dev_similar_incidents
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_similar_incidents_last_modified enable;

