-- liquibase formatted sql
-- changeset HALODB:1764329876406 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_deleted.sql:null:cb48beb405fd03defd4c40a81e01c0334c5e843c:create

create or replace editionable trigger halodb.trg_mpd_substance_deleted before
    delete on halodb.mpd_substance
    for each row
begin
    insert into mpd_substance_delete_log (
        pk,
        mpd_substance_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_delete_log_pk.nextval,
               :old.mpd_substance_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_deleted enable;

