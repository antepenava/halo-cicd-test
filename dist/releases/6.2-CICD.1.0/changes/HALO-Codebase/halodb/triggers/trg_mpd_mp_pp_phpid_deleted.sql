-- liquibase formatted sql
-- changeset HALODB:1764329871991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_phpid_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_phpid_deleted.sql:null:1ccfc5cdbdcda9bab4dd347a0ca8cdbb933b47bb:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_phpid_deleted before
    delete on halodb.mpd_mp_pp_phpid
    for each row
begin
    insert into mpd_mp_pp_phpid_delete_log (
        pk,
        mpd_mp_pp_phpid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_phpid_delete_log_pk.nextval,
               :old.mpd_mp_pp_phpid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_phpid_deleted enable;

