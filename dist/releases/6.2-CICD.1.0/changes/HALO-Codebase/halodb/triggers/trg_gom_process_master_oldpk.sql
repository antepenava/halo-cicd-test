-- liquibase formatted sql
-- changeset HALODB:1764329810870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_oldpk.sql:null:b690b1e83f94813509afe8be22119c46ed3b086d:create

create or replace editionable trigger halodb.trg_gom_process_master_oldpk before
    insert on halodb.gom_process_master
    for each row
begin
    if :new.master_id is null then
        select
            halo.gom_process_master_seq.nextval
        into :new.master_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_process_master_oldpk enable;

