-- liquibase formatted sql
-- changeset HALODB:1764329766927 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_7_1_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_7_1_r_last_modified.sql:null:f10e5146b359db81a7187d02499e926811bb7c65:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_7_1_r_last_modified before
    insert or update on halodb.gom_e2br3_d_7_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_7_1_r_last_modified enable;

