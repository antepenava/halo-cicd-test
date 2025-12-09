-- liquibase formatted sql
-- changeset HALODB:1764329740767 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_audit_clob_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_audit_clob_pk.sql:null:d6ddcdbc9c14969d5de26acdbd743582db73ebe6:create

create or replace editionable trigger halodb.trg_gom_audit_clob_pk before
    insert on halodb.gom_audit_clob
    for each row
begin
    if :new.gom_audit_clob_id is null then
        :new.gom_audit_clob_id := halo.gom_audit_clob_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_audit_clob_pk enable;

