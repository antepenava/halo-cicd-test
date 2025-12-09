-- liquibase formatted sql
-- changeset HALODB:1764329806429 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentities_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentities_oldpk.sql:null:45b0cd2062f9032e3b0330b159a22ac75f9c8c6d:create

create or replace editionable trigger halodb.trg_gom_orgentities_oldpk before
    insert on halodb.gom_orgentities
    for each row
begin
    if :new.orgentities_id is null then
        select
            halo.gom_process_master_seq.nextval
        into :new.orgentities_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_orgentities_oldpk enable;

