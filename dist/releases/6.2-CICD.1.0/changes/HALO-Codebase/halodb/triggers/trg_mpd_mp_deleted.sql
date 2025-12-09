-- liquibase formatted sql
-- changeset HALODB:1764329864901 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_deleted.sql:null:d442d080ba16851f706ba7388df5609e3fb77bfc:create

create or replace editionable trigger halodb.trg_mpd_mp_deleted before
    delete on halodb.mpd_mp
    for each row
begin
    insert into mpd_mp_delete_log (
        pk,
        mpd_mp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_delete_log_pk.nextval,
               :old.mpd_mp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_deleted enable;

