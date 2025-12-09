-- liquibase formatted sql
-- changeset HALODB:1764329870367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_deleted.sql:null:f39c9093687c8fbf3e484df19dd978a63e9fe8ee:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_deleted before
    delete on halodb.mpd_mp_pp
    for each row
begin
    insert into mpd_mp_pp_delete_log (
        pk,
        mpd_mp_pp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_delete_log_pk.nextval,
               :old.mpd_mp_pp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_deleted enable;

