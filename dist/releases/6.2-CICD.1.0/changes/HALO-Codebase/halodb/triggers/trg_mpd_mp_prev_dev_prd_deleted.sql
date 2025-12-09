-- liquibase formatted sql
-- changeset HALODB:1764329872604 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_prev_dev_prd_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_prev_dev_prd_deleted.sql:null:8b04781065235c4505e9364290737c07ab38e9fa:create

create or replace editionable trigger halodb.trg_mpd_mp_prev_dev_prd_deleted before
    delete on halodb.mpd_mp_prev_dev_prd
    for each row
begin
    insert into mpd_mp_prev_dev_prd_delete_log (
        pk,
        mpd_mp_prev_dev_prd_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_prev_dev_prd_delete_log_pk.nextval,
               :old.mpd_mp_prev_dev_prd_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_prev_dev_prd_deleted enable;

