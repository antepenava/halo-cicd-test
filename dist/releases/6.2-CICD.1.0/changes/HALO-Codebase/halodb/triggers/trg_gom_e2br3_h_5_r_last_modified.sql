-- liquibase formatted sql
-- changeset HALODB:1764329800412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_h_5_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_h_5_r_last_modified.sql:null:79f1133a15140c2c918700e2505a8043dcb724de:create

create or replace editionable trigger halodb.trg_gom_e2br3_h_5_r_last_modified before
    insert or update on halodb.gom_e2br3_h_5_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_h_5_r_last_modified enable;

