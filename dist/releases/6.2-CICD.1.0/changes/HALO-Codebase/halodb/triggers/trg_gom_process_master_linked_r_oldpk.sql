-- liquibase formatted sql
-- changeset HALODB:1764329810103 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_linked_r_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_linked_r_oldpk.sql:null:78aa19a37e75f5c643ece7524e51c721c07c7a5d:create

create or replace editionable trigger halodb.trg_gom_process_master_linked_r_oldpk before
    insert on halodb.gom_process_master_linked_records
    for each row
begin
    if :new.id is null then
        select
            halo.gom_process_master_linked_records_seq.nextval
        into :new.id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_process_master_linked_r_oldpk enable;

