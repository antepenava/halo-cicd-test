-- liquibase formatted sql
-- changeset HALODB:1764329875325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sp_link_pi_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sp_link_pi_deleted.sql:null:cdddcc6030d4636d43242c942fad334b5241981a:create

create or replace editionable trigger halodb.trg_mpd_sp_link_pi_deleted before
    delete on halodb.mpd_sp_link_pi
    for each row
begin
    insert into mpd_sp_link_pi_delete_log (
        pk,
        mpd_sp_link_pi_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sp_link_pi_delete_log_pk.nextval,
               :old.mpd_sp_link_pi_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sp_link_pi_deleted enable;

