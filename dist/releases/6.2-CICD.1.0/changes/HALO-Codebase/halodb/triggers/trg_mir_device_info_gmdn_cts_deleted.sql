-- liquibase formatted sql
-- changeset HALODB:1764329844545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_info_gmdn_cts_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_info_gmdn_cts_deleted.sql:null:cc929587b595b8907e6ef3a9d8701d7e7dccc591:create

create or replace editionable trigger halodb.trg_mir_device_info_gmdn_cts_deleted before
    delete on halodb.mir_device_info_gmdn_cts
    for each row
begin
    insert into mir_device_info_gmdn_cts_delete_log (
        pk,
        mir_device_info_gmdn_cts_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_info_gmdn_cts_delete_log_pk.nextval,
               :old.mir_device_info_gmdn_cts_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_info_gmdn_cts_deleted enable;

