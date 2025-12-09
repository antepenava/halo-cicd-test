-- liquibase formatted sql
-- changeset HALODB:1764329800919 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_es_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_es_oldpk.sql:null:62aa2d9c8a5bfbe66f80251ba1e6cfdda2e56a6c:create

create or replace editionable trigger halodb.trg_gom_es_oldpk before
    insert on halodb.gom_es
    for each row
begin
    if :new.es_id is null then
        select
            halo.gom_es_seq.nextval
        into :new.es_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_es_oldpk enable;

