create or replace editionable trigger halodb.trg_gom_event_adjudication_deleted before
    delete on halodb.gom_event_adjudication
    for each row
begin
    insert into gom_event_adjudication_delete_log (
        pk,
        gom_event_adjudication_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_event_adjudication_delete_log_pk.nextval,
               :old.gom_event_adjudication_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_event_adjudication_deleted enable;


-- sqlcl_snapshot {"hash":"3c441cb6ff108692305b61186f1d1208b220cd91","type":"TRIGGER","name":"TRG_GOM_EVENT_ADJUDICATION_DELETED","schemaName":"HALODB","sxml":""}