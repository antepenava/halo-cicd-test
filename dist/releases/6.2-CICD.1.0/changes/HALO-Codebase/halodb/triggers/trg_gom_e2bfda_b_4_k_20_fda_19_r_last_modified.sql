-- liquibase formatted sql
-- changeset HALODB:1764329750728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2bfda_b_4_k_20_fda_19_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2bfda_b_4_k_20_fda_19_r_last_modified.sql:null:7c1b1698c6003285738c5f3f5533473fd31699a3:create

create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_last_modified before
    insert or update on halodb.gom_e2bfda_b_4_k_20_fda_19_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_last_modified enable;

