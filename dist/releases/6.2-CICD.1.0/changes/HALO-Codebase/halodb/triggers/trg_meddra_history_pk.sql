-- liquibase formatted sql
-- changeset HALODB:1764329829595 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_history_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_history_pk.sql:null:8f2ac9c800ba1079d988d244c9a6cf788acf0f77:create

create or replace editionable trigger halodb.trg_meddra_history_pk before
    insert on halodb.meddra_history
    for each row
begin
    if :new.meddra_history_id is null then
        :new.meddra_history_id := halo.seq_meddra_history_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_meddra_history_pk enable;

