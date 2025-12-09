-- liquibase formatted sql
-- changeset HALODB:1764329736550 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_ct_hierarchy_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_ct_hierarchy_last_modified.sql:null:58741f58f18a187380df0e214008a70cb3c3e296:create

create or replace editionable trigger halodb.trg_gmdn_ct_hierarchy_last_modified before
    insert or update on halodb.gmdn_ct_hierarchy
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_ct_hierarchy_last_modified enable;

