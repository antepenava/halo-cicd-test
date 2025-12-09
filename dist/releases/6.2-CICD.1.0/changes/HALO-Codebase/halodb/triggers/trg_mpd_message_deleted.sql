-- liquibase formatted sql
-- changeset HALODB:1764329862169 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_message_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_message_deleted.sql:null:53ea6f3e242c3263d6e78b4ad9ed602e88121ac0:create

create or replace editionable trigger halodb.trg_mpd_message_deleted before
    delete on halodb.mpd_message
    for each row
begin
    insert into mpd_message_delete_log (
        pk,
        mpd_message_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_message_delete_log_pk.nextval,
               :old.mpd_message_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_message_deleted enable;

