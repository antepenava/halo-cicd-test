-- liquibase formatted sql
-- changeset HALODB:1764329861914 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_devid_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_devid_deleted.sql:null:4dfdce2c768e52b5d5320e6bb8905c0dea134f45:create

create or replace editionable trigger halodb.trg_mpd_device_devid_deleted before
    delete on halodb.mpd_device_devid
    for each row
begin
    insert into mpd_device_devid_delete_log (
        pk,
        mpd_device_devid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_device_devid_delete_log_pk.nextval,
               :old.mpd_device_devid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_device_devid_deleted enable;

