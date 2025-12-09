-- liquibase formatted sql
-- changeset HALODB:1764329868419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_mpid_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_mpid_deleted.sql:null:df0b73468018ff6d38a7e783f4a9f99439b5979d:create

create or replace editionable trigger halodb.trg_mpd_mp_mpid_deleted before
    delete on halodb.mpd_mp_mpid
    for each row
begin
    insert into mpd_mp_mpid_delete_log (
        pk,
        mpd_mp_mpid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_mpid_delete_log_pk.nextval,
               :old.mpd_mp_mpid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_mpid_deleted enable;

