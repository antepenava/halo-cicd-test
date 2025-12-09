-- liquibase formatted sql
-- changeset HALODB:1764329874824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sp_deleted.sql:null:ce354a16042770eb26279f10607388a8114693d8:create

create or replace editionable trigger halodb.trg_mpd_sp_deleted before
    delete on halodb.mpd_sp
    for each row
begin
    insert into mpd_sp_delete_log (
        pk,
        mpd_sp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sp_delete_log_pk.nextval,
               :old.mpd_sp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sp_deleted enable;

