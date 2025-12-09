-- liquibase formatted sql
-- changeset HALODB:1764329877333 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_name_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_name_deleted.sql:null:5e589536ecbbe648b3674eb0282eb23a2447ba63:create

create or replace editionable trigger halodb.trg_mpd_substance_name_deleted before
    delete on halodb.mpd_substance_name
    for each row
begin
    insert into mpd_substance_name_delete_log (
        pk,
        mpd_substance_name_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_name_delete_log_pk.nextval,
               :old.mpd_substance_name_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_name_deleted enable;

