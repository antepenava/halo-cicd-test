-- liquibase formatted sql
-- changeset HALODB:1764329750872 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2bfda_b_4_k_20_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2bfda_b_4_k_20_last_modified.sql:null:a6d2674837957fd7af53c4115388924c13aaf696:create

create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_last_modified before
    insert or update on halodb.gom_e2bfda_b_4_k_20
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_last_modified enable;

