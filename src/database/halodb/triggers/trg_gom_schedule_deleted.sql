create or replace editionable trigger halodb.trg_gom_schedule_deleted before
    delete on halodb.gom_schedule
    for each row
begin
    insert into gom_schedule_delete_log (
        pk,
        gom_schedule_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_schedule_delete_log_pk.nextval,
               :old.schedule_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_schedule_deleted enable;


-- sqlcl_snapshot {"hash":"da24f63f2146f8b008809324463466fc2fd4bdec","type":"TRIGGER","name":"TRG_GOM_SCHEDULE_DELETED","schemaName":"HALODB","sxml":""}