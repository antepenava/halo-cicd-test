-- liquibase formatted sql
-- changeset HALODB:1764329865453 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_group_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_group_deleted.sql:null:bb796ece38131bc839f19540dccaacd228926b26:create

create or replace editionable trigger halodb.trg_mpd_mp_group_deleted before
    delete on halodb.mpd_mp_group
    for each row
begin
    insert into mpd_mp_group_delete_log (
        pk,
        mpd_mp_group_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_group_delete_log_pk.nextval,
               :old.mpd_mp_group_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_group_deleted enable;

