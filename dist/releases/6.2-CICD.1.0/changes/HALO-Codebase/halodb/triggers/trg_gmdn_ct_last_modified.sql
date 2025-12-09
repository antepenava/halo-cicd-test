-- liquibase formatted sql
-- changeset HALODB:1764329736633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_ct_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_ct_last_modified.sql:null:1228f9274b9c56cd3e6f5c2340aa458d02e9bb3e:create

create or replace editionable trigger halodb.trg_gmdn_ct_last_modified before
    insert or update on halodb.gmdn_ct
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_ct_last_modified enable;

