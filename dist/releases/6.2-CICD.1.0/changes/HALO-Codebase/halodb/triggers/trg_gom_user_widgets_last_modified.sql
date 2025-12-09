-- liquibase formatted sql
-- changeset HALODB:1764329823471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_widgets_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_widgets_last_modified.sql:null:6ef33097aac8904e6aee6a5dcfae9fe8f016de0e:create

create or replace editionable trigger halodb.trg_gom_user_widgets_last_modified before
    insert or update on halodb.gom_user_widgets
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_user_widgets_last_modified enable;

