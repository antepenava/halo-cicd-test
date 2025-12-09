-- liquibase formatted sql
-- changeset HALODB:1764329741105 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_capa_x_group_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_capa_x_group_last_modified.sql:null:2fe27eb065aa05698d9e547498862e0822cd59b3:create

create or replace editionable trigger halodb.trg_gom_capa_x_group_last_modified before
    insert or update on halodb.gom_capa_x_group
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_capa_x_group_last_modified enable;

