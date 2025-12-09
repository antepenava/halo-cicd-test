-- liquibase formatted sql
-- changeset HALODB:1764329862328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_message_result_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_message_result_deleted.sql:null:fa9498a182549c8c0a2f3f140e3247e0ca3d3ce6:create

create or replace editionable trigger halodb.trg_mpd_message_result_deleted before
    delete on halodb.mpd_message_result
    for each row
begin
    insert into mpd_message_result_delete_log (
        pk,
        mpd_message_result_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_message_result_delete_log_pk.nextval,
               :old.mpd_message_result_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_message_result_deleted enable;

