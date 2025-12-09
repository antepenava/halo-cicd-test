-- liquibase formatted sql
-- changeset HALODB:1764329862686 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_atc_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_atc_deleted.sql:null:dec2047d5088f969653251ef6fd3a925f8703119:create

create or replace editionable trigger halodb.trg_mpd_mp_atc_deleted before
    delete on halodb.mpd_mp_atc
    for each row
begin
    insert into mpd_mp_atc_delete_log (
        pk,
        mpd_mp_atc_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_atc_delete_log_pk.nextval,
               :old.mpd_mp_atc_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_atc_deleted enable;

