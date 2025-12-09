-- liquibase formatted sql
-- changeset HALODB:1764329843728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_info_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_info_deleted.sql:null:aa9c47cc2fde3803f0e539a80c093d65f669db89:create

create or replace editionable trigger halodb.trg_mir_device_info_deleted before
    delete on halodb.mir_device_info
    for each row
begin
    insert into mir_device_info_delete_log (
        pk,
        mir_device_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_info_delete_log_pk.nextval,
               :old.mir_device_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_info_deleted enable;

