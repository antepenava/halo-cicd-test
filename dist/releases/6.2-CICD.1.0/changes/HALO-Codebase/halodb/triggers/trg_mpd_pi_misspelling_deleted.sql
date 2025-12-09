-- liquibase formatted sql
-- changeset HALODB:1764329873590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_misspelling_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_misspelling_deleted.sql:null:fd5ba3d2425e1f0ba50ec95410fdf4ae88ecc9dc:create

create or replace editionable trigger halodb.trg_mpd_pi_misspelling_deleted before
    delete on halodb.mpd_pi_misspelling
    for each row
begin
    insert into mpd_pi_misspelling_delete_log (
        pk,
        mpd_pi_misspelling_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_misspelling_delete_log_pk.nextval,
               :old.mpd_pi_misspelling_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_misspelling_deleted enable;

