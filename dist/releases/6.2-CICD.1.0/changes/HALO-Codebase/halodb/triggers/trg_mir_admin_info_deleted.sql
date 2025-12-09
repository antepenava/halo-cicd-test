-- liquibase formatted sql
-- changeset HALODB:1764329834110 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_admin_info_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_admin_info_deleted.sql:null:4605cd9fdce532c617a6215d89fe05cb1f9064d7:create

create or replace editionable trigger halodb.trg_mir_admin_info_deleted before
    delete on halodb.mir_admin_info
    for each row
begin
    insert into mir_admin_info_delete_log (
        pk,
        mir_admin_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_admin_info_delete_log_pk.nextval,
               :old.mir_admin_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_admin_info_deleted enable;

