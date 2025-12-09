-- liquibase formatted sql
-- changeset HALODB:1764329865721 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_ind_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_ind_deleted.sql:null:12182b8975812b620de1ad9d6e985a4b221ed79d:create

create or replace editionable trigger halodb.trg_mpd_mp_ind_deleted before
    delete on halodb.mpd_mp_ind
    for each row
begin
    insert into mpd_mp_ind_delete_log (
        pk,
        mpd_mp_ind_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_ind_delete_log_pk.nextval,
               :old.mpd_mp_ind_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_ind_deleted enable;

