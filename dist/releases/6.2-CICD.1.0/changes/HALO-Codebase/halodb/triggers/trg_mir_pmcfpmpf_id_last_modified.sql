-- liquibase formatted sql
-- changeset HALODB:1764329851808 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_pmcfpmpf_id_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_pmcfpmpf_id_last_modified.sql:null:15a4b2fcdf26daea55bacc4f8b9ef689f78b9932:create

create or replace editionable trigger halodb.trg_mir_pmcfpmpf_id_last_modified before
    insert or update on halodb.mir_pmcfpmpf_id
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_pmcfpmpf_id_last_modified enable;

