-- liquibase formatted sql
-- changeset HALODB:1764329828688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_imdrf_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_imdrf_last_modified.sql:null:8e3fa1ed3a49019bec7bbf070ed7bfa15d996e8c:create

create or replace editionable trigger halodb.trg_imdrf_last_modified before
    insert or update on halodb.imdrf
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_imdrf_last_modified enable;

