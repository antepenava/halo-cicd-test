-- liquibase formatted sql
-- changeset HALODB:1764329844101 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_info_distrib_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_info_distrib_deleted.sql:null:b0e7a3542c4a79007a45a4d7b9efccd55c899f74:create

create or replace editionable trigger halodb.trg_mir_device_info_distrib_deleted before
    delete on halodb.mir_device_info_distrib
    for each row
begin
    insert into mir_device_info_distrib_delete_log (
        pk,
        mir_device_info_distrib_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_info_distrib_delete_log_pk.nextval,
               :old.mir_device_info_distrib_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_info_distrib_deleted enable;

