-- liquibase formatted sql
-- changeset HALODB:1764329830141 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hlt_pref_comp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hlt_pref_comp_last_modified.sql:null:7a4825fb8416654cc265e28407d508c5739eb144:create

create or replace editionable trigger halodb.trg_meddra_hlt_pref_comp_last_modified before
    insert or update on halodb.meddra_hlt_pref_comp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlt_pref_comp_last_modified enable;

