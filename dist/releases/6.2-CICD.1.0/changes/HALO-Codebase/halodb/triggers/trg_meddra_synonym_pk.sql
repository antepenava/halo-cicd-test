-- liquibase formatted sql
-- changeset HALODB:1764329832738 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_synonym_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_synonym_pk.sql:null:b78df592633f346e36a79984ed8071e34296d16c:create

create or replace editionable trigger halodb.trg_meddra_synonym_pk before
    insert on halodb.meddra_synonym
    for each row
begin
    if :new.meddra_synonym_id is null then
        :new.meddra_synonym_id := halo.seq_meddra_synonym_pk.nextval;
    end if;

    if :new.created_date is null then
        :new.created_date := current_timestamp;
    end if;

end;
/

alter trigger halodb.trg_meddra_synonym_pk enable;

