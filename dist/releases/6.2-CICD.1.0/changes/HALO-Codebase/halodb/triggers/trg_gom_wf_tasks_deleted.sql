-- liquibase formatted sql
-- changeset HALODB:1764329828190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_tasks_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_tasks_deleted.sql:null:c964d156dd5f3405de558714021ae555a0059d9a:create

create or replace editionable trigger halodb.trg_gom_wf_tasks_deleted before
    delete on halodb.gom_wf_tasks
    for each row
begin
    insert into gom_wf_tasks_delete_log (
        pk,
        gom_wf_tasks_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_tasks_delete_log_pk.nextval,
               :old.gom_wf_tasks_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_tasks_deleted enable;

