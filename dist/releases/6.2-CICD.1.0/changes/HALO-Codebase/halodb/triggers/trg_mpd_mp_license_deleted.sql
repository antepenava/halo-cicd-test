-- liquibase formatted sql
-- changeset HALODB:1764329867899 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_license_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_license_deleted.sql:null:0cc968c2ff3cecf3689b5b5880cea6444124fe0d:create

create or replace editionable trigger halodb.trg_mpd_mp_license_deleted before
    delete on halodb.mpd_mp_license
    for each row
begin
    insert into mpd_mp_license_delete_log (
        pk,
        mpd_mp_license_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_license_delete_log_pk.nextval,
               :old.mpd_mp_license_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_license_deleted enable;

