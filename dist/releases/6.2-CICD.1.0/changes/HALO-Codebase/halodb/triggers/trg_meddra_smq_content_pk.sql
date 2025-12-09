-- liquibase formatted sql
-- changeset HALODB:1764329831573 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_content_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_content_pk.sql:null:53bd6f49417df3ad31a4667949398eaac53a3fe5:create

create or replace editionable trigger halodb.trg_meddra_smq_content_pk before
    insert on halodb.meddra_smq_content
    for each row
begin
    if :new.meddra_smq_content_id is null then
        :new.meddra_smq_content_id := halo.seq_meddra_smq_content_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_meddra_smq_content_pk enable;

