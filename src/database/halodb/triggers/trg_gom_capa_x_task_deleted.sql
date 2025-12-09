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


-- sqlcl_snapshot {"hash":"d3c231fd3ff6927d3220d94b9f928448aff731be","type":"TRIGGER","name":"TRG_GOM_CAPA_X_TASK_DELETED","schemaName":"HALODB","sxml":""}