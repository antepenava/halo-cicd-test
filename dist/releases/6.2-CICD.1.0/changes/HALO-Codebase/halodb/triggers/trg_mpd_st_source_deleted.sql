-- liquibase formatted sql
-- changeset HALODB:1764329876233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_source_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_source_deleted.sql:null:7e108d2d2e990e4c1704a9f6629706902a520120:create

create or replace editionable trigger halodb.trg_mpd_st_source_deleted before
    delete on halodb.mpd_st_source
    for each row
begin
    insert into mpd_st_source_delete_log (
        pk,
        mpd_st_source_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_source_delete_log_pk.nextval,
               :old.mpd_st_source_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_source_deleted enable;

