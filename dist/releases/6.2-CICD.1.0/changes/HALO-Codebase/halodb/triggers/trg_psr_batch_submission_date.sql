-- liquibase formatted sql
-- changeset HALODB:1764329879090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_psr_batch_submission_date.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_psr_batch_submission_date.sql:null:37a26b215c7b80de8222e75256b84cd53028cc6d:create

create or replace editionable trigger halodb.trg_psr_batch_submission_date before
    insert on halodb.psr_batch
    for each row
begin
    if :new.psr_batch_id is null then
        :new.psr_batch_id := halo.seq_psr_batch_pk.nextval;
    end if;

    if :new.submission_date is null then
        :new.submission_date := sysdate;
    end if;

end;
/

alter trigger halodb.trg_psr_batch_submission_date enable;

