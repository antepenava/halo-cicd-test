-- liquibase formatted sql
-- changeset HALODB:1764329878246 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_psr_approval_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_psr_approval_deleted.sql:null:50770c97d03d1f671766e0b84c58d7229ccffd8d:create

create or replace editionable trigger halodb.trg_psr_approval_deleted before
    delete on halodb.psr_approval
    for each row
begin
    insert into psr_approval_delete_log (
        pk,
        psr_approval_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_psr_approval_delete_log_pk.nextval,
               :old.psr_approval_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_psr_approval_deleted enable;

