-- liquibase formatted sql
-- changeset HALODB:1764329869638 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_package_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_package_deleted.sql:null:f937def251a038d9bb546b7890bd3b278ed885f3:create

create or replace editionable trigger halodb.trg_mpd_mp_package_deleted before
    delete on halodb.mpd_mp_package
    for each row
begin
    insert into mpd_mp_package_delete_log (
        pk,
        mpd_mp_package_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_package_delete_log_pk.nextval,
               :old.mpd_mp_package_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_package_deleted enable;

