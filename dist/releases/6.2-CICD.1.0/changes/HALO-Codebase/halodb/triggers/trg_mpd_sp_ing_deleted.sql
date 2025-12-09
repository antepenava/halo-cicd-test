-- liquibase formatted sql
-- changeset HALODB:1764329874909 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sp_ing_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sp_ing_deleted.sql:null:3d89fd7e232c891d6efa276a04ef783e0a94d0cc:create

create or replace editionable trigger halodb.trg_mpd_sp_ing_deleted before
    delete on halodb.mpd_sp_ing
    for each row
begin
    insert into mpd_sp_ing_delete_log (
        pk,
        mpd_sp_ing_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sp_ing_delete_log_pk.nextval,
               :old.mpd_sp_ing_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sp_ing_deleted enable;

