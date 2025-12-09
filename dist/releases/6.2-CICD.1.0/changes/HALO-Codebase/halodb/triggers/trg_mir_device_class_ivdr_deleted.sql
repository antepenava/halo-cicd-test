-- liquibase formatted sql
-- changeset HALODB:1764329838306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_class_ivdr_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_class_ivdr_deleted.sql:null:09389f50948d9a435a9964afce07ce64502e95d9:create

create or replace editionable trigger halodb.trg_mir_device_class_ivdr_deleted before
    delete on halodb.mir_device_class_ivdr
    for each row
begin
    insert into mir_device_class_ivdr_delete_log (
        pk,
        mir_device_class_ivdr_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_class_ivdr_delete_log_pk.nextval,
               :old.mir_device_class_ivdr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_class_ivdr_deleted enable;

