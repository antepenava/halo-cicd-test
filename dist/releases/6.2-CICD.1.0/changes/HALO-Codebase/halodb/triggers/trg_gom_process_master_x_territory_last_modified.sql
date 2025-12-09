-- liquibase formatted sql
-- changeset HALODB:1764329812771 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_territory_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_territory_last_modified.sql:null:6c4da3c3e8598d3d1dd1bba700d346f74a9f08cf:create

create or replace editionable trigger halodb.trg_gom_process_master_x_territory_last_modified before
    insert or update on halodb.gom_process_master_x_territory
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_territory_last_modified enable;

