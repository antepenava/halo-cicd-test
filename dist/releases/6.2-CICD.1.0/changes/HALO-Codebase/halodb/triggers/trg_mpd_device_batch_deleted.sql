-- liquibase formatted sql
-- changeset HALODB:1764329861668 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_batch_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_batch_deleted.sql:null:4cee9d91d2da404543539ed739b76f2c29f255ba:create

create or replace editionable trigger halodb.trg_mpd_device_batch_deleted before
    delete on halodb.mpd_device_batch
    for each row
begin
    insert into mpd_device_batch_delete_log (
        pk,
        mpd_device_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_device_batch_delete_log_pk.nextval,
               :old.mpd_device_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_device_batch_deleted enable;

