-- liquibase formatted sql
-- changeset HALODB:1764329827087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_actions_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_actions_deleted.sql:null:d144be19c9bfe8fffdd73c861cfc255dfd6ba920:create

create or replace editionable trigger halodb.trg_gom_wf_task_actions_deleted before
    delete on halodb.gom_wf_task_actions
    for each row
begin
    insert into gom_wf_task_actions_delete_log (
        pk,
        gom_wf_task_actions_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_task_actions_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_task_actions_deleted enable;

