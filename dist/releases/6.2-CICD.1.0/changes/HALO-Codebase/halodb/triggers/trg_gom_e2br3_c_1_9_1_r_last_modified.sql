-- liquibase formatted sql
-- changeset HALODB:1764329752170 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_1_9_1_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_1_9_1_r_last_modified.sql:null:f8481b8b649a535c98ec3f3609fb947b0af61548:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_1_9_1_r_last_modified before
    insert or update on halodb.gom_e2br3_c_1_9_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_1_9_1_r_last_modified enable;

