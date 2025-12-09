-- liquibase formatted sql
-- changeset HALODB:1764329839227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_class_mdr_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_class_mdr_deleted.sql:null:51f6c7f0476483566fafeb1a8006abcb24551436:create

create or replace editionable trigger halodb.trg_mir_device_class_mdr_deleted before
    delete on halodb.mir_device_class_mdr
    for each row
begin
    insert into mir_device_class_mdr_delete_log (
        pk,
        mir_device_class_mdr_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_class_mdr_delete_log_pk.nextval,
               :old.mir_device_class_mdr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_class_mdr_deleted enable;

