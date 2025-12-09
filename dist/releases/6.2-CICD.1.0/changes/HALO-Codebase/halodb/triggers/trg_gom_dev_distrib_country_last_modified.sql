-- liquibase formatted sql
-- changeset HALODB:1764329743840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_distrib_country_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_distrib_country_last_modified.sql:null:0aafd97e019f5bc44274c9f4bf30ec7e98665ea1:create

create or replace editionable trigger halodb.trg_gom_dev_distrib_country_last_modified before
    insert or update on halodb.gom_dev_distrib_country
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_distrib_country_last_modified enable;

