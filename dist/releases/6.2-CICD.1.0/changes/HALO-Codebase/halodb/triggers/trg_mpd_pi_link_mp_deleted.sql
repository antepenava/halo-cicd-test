-- liquibase formatted sql
-- changeset HALODB:1764329873420 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_link_mp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_link_mp_deleted.sql:null:7ccd12ac2488950dc103d13849b75575440f6466:create

create or replace editionable trigger halodb.trg_mpd_pi_link_mp_deleted before
    delete on halodb.mpd_pi_link_mp
    for each row
begin
    insert into mpd_pi_link_mp_delete_log (
        pk,
        mpd_pi_link_mp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_link_mp_delete_log_pk.nextval,
               :old.mpd_pi_link_mp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_link_mp_deleted enable;

