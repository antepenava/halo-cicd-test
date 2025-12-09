-- liquibase formatted sql
-- changeset HALODB:1764329830497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_intl_ord_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_intl_ord_last_modified.sql:null:a61dbf1b98ba46b2f6e9cb2656c677085bc5beaf:create

create or replace editionable trigger halodb.trg_meddra_intl_ord_last_modified before
    insert or update on halodb.meddra_intl_ord
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_intl_ord_last_modified enable;

