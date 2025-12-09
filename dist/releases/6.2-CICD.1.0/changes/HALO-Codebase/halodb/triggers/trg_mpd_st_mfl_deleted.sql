-- liquibase formatted sql
-- changeset HALODB:1764329875818 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_mfl_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_mfl_deleted.sql:null:5edd4c474dc26c63c6bfda158edcabdcb56dc6db:create

create or replace editionable trigger halodb.trg_mpd_st_mfl_deleted before
    delete on halodb.mpd_st_mfl
    for each row
begin
    insert into mpd_st_mfl_delete_log (
        pk,
        mpd_st_mfl_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_mfl_delete_log_pk.nextval,
               :old.mpd_st_mfl_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_mfl_deleted enable;

