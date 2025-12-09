-- liquibase formatted sql
-- changeset HALODB:1764329827634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_notifications_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_notifications_deleted.sql:null:98a54a5e9317aede623f94bf56826696f02a3c66:create

create or replace editionable trigger halodb.trg_gom_wf_task_notifications_deleted before
    delete on halodb.gom_wf_task_notifications
    for each row
begin
    insert into gom_wf_task_notifications_delete_log (
        pk,
        gom_wf_task_notifications_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_task_notifications_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_task_notifications_deleted enable;

