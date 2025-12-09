-- liquibase formatted sql
-- changeset HALODB:1764329872335 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_roa_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_roa_deleted.sql:null:40a4a42d13c401c3feca0e3ed67e562aa3fb61d9:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_roa_deleted before
    delete on halodb.mpd_mp_pp_roa
    for each row
begin
    insert into mpd_mp_pp_roa_delete_log (
        pk,
        mpd_mp_pp_roa_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_roa_delete_log_pk.nextval,
               :old.mpd_mp_pp_roa_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_roa_deleted enable;

