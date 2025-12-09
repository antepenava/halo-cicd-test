-- liquibase formatted sql
-- changeset HALODB:1764329829339 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hierarchy_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hierarchy_last_modified.sql:null:1990bb3d646116ca58f22e2a84ede57862748772:create

create or replace editionable trigger halodb.trg_meddra_hierarchy_last_modified before
    insert or update on halodb.meddra_hierarchy
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hierarchy_last_modified enable;

