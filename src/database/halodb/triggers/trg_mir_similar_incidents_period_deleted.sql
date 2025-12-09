create or replace editionable trigger halodb.trg_mir_similar_incidents_period_deleted before
    delete on halodb.mir_similar_incidents_period
    for each row
begin
    insert into mir_similar_incidents_period_delete_log (
        pk,
        mir_similar_incidents_period_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_similar_incidents_period_delete_log_pk.nextval,
               :old.mir_similar_incidents_period_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_similar_incidents_period_deleted enable;


-- sqlcl_snapshot {"hash":"ca13da05756c992a9b334880fc8257bfd0d88ac8","type":"TRIGGER","name":"TRG_MIR_SIMILAR_INCIDENTS_PERIOD_DELETED","schemaName":"HALODB","sxml":""}