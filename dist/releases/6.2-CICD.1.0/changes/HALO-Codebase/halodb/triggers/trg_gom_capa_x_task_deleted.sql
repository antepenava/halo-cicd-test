-- liquibase formatted sql
-- changeset HALODB:1764329741434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_capa_x_task_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_capa_x_task_deleted.sql:null:4100519e9444c8e3bba5989c3c626b8e5029dcab:create

create or replace editionable trigger halodb.trg_gom_capa_x_task_deleted before
    delete on halodb.gom_capa_x_task
    for each row
begin
    insert into gom_capa_x_task_delete_log (
        pk,
        gom_capa_x_task_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_capa_x_task_delete_log_pk.nextval,
               :old.cxt_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_capa_x_task_deleted enable;

