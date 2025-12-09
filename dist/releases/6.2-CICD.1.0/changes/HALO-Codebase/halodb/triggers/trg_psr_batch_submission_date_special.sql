-- liquibase formatted sql
-- changeset HALODB:1764329879162 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_psr_batch_submission_date_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_psr_batch_submission_date_special.sql:null:8a8f2fd9eceef67d4695cc6120a712f2fda10d79:create

create or replace editionable trigger halodb.trg_psr_batch_submission_date_special before
    insert on halodb.psr_batch
    for each row
begin
    if :new.submission_date is null then
        :new.submission_date := sysdate;
    end if;
end;
/

alter trigger halodb.trg_psr_batch_submission_date_special enable;

