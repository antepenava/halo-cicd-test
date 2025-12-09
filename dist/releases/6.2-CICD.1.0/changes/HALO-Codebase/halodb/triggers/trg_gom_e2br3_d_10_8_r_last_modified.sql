-- liquibase formatted sql
-- changeset HALODB:1764329765514 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_10_8_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_10_8_r_last_modified.sql:null:d1d9e547b5c7b95c97bfdd6876e90d98748dc4b9:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_10_8_r_last_modified before
    insert or update on halodb.gom_e2br3_d_10_8_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_10_8_r_last_modified enable;

