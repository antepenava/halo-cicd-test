-- liquibase formatted sql
-- changeset HALODB:1764329826772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_oldpk.sql:null:854eb511b1bcbe53a6e17ba7f2cf108af29a6de9:create

create or replace editionable trigger halodb.trg_gom_wf_oldpk before
    insert on halodb.gom_wf
    for each row
begin
    if :new.wf_id is null then
        select
            halo.gom_wf_id_seq.nextval
        into :new.wf_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_wf_oldpk enable;

