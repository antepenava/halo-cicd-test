-- liquibase formatted sql
-- changeset HALODB:1764329875652 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_atc_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_atc_deleted.sql:null:52edf8d4bfe2d3c69923989731db7f69ace6ff50:create

create or replace editionable trigger halodb.trg_mpd_st_atc_deleted before
    delete on halodb.mpd_st_atc
    for each row
begin
    insert into mpd_st_atc_delete_log (
        pk,
        mpd_st_atc_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_atc_delete_log_pk.nextval,
               :old.mpd_st_atc_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_atc_deleted enable;

