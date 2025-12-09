-- liquibase formatted sql
-- changeset HALODB:1764329736820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_ct_x_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_ct_x_term_last_modified.sql:null:34e2c76bd79f96e83faff1e688effced07e5dedd:create

create or replace editionable trigger halodb.trg_gmdn_ct_x_term_last_modified before
    insert or update on halodb.gmdn_ct_x_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_ct_x_term_last_modified enable;

