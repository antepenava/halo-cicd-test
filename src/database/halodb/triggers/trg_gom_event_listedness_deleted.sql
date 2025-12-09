create or replace editionable trigger halodb.trg_gom_event_listedness_deleted before
    delete on halodb.gom_event_listedness
    for each row
begin
    insert into gom_event_listedness_delete_log (
        pk,
        gom_event_listedness_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_event_listedness_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_event_listedness_deleted enable;


-- sqlcl_snapshot {"hash":"6a1c4e6120525eeb677b7202b01806b03acc944c","type":"TRIGGER","name":"TRG_GOM_EVENT_LISTEDNESS_DELETED","schemaName":"HALODB","sxml":""}