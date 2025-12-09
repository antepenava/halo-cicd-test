-- liquibase formatted sql
-- changeset HALODB:1764329811708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_assignee_upd.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_assignee_upd.sql:null:c932f6bd12d0c3052b763101e0b9bf01b201fa4b:create

create or replace editionable trigger halodb.trg_gom_process_master_x_assignee_upd before
    update on halodb.gom_process_master_x_assignee
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_process_master_x_assignee_upd enable;

