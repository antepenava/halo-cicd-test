-- liquibase formatted sql
-- changeset HALODB:1764329773606 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_9_4_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_9_4_r_last_modified.sql:null:598d683c2d563f92fa9514db9a090a17381f330b:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_9_4_r_last_modified before
    insert or update on halodb.gom_e2br3_d_9_4_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_9_4_r_last_modified enable;

