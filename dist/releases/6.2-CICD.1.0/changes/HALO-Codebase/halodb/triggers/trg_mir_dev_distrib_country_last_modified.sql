-- liquibase formatted sql
-- changeset HALODB:1764329836247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_distrib_country_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_distrib_country_last_modified.sql:null:4a67bb9fd8b576b6f6c352457aa2f4f511c2bd71:create

create or replace editionable trigger halodb.trg_mir_dev_distrib_country_last_modified before
    insert or update on halodb.mir_dev_distrib_country
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_distrib_country_last_modified enable;

