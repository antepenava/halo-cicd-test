-- liquibase formatted sql
-- changeset HALODB:1764329800006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_h_3_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_h_3_r_last_modified.sql:null:ca812a2a6721fe9c3bc9453c29861aa755f36285:create

create or replace editionable trigger halodb.trg_gom_e2br3_h_3_r_last_modified before
    insert or update on halodb.gom_e2br3_h_3_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_h_3_r_last_modified enable;

