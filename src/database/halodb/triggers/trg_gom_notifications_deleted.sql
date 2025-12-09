create or replace editionable trigger halodb.trg_gom_notifications_deleted before
    delete on halodb.gom_notifications
    for each row
begin
    insert into gom_notifications_delete_log (
        pk,
        gom_notifications_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_notifications_delete_log_pk.nextval,
               :old.gom_notifications_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_notifications_deleted enable;


-- sqlcl_snapshot {"hash":"76fb7dfb8d65166391fb019f0b4a958883fb9c32","type":"TRIGGER","name":"TRG_GOM_NOTIFICATIONS_DELETED","schemaName":"HALODB","sxml":""}