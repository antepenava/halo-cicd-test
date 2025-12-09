-- liquibase formatted sql
-- changeset HALODB:1764329736989 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_term_last_modified.sql:null:293a8609da27f0cd08c7e0cbfa71e7db6714214f:create

create or replace editionable trigger halodb.trg_gmdn_term_last_modified before
    insert or update on halodb.gmdn_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_term_last_modified enable;

