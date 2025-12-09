-- liquibase formatted sql
-- changeset HALODB:1764329861826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_deleted.sql:null:5abf691fa36a20f6147b7b88c5ba1bc42183582a:create

create or replace editionable trigger halodb.trg_mpd_device_deleted before
    delete on halodb.mpd_device
    for each row
begin
    insert into mpd_device_delete_log (
        pk,
        mpd_device_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_device_delete_log_pk.nextval,
               :old.mpd_device_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_device_deleted enable;

