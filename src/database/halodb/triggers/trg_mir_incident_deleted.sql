create or replace editionable trigger halodb.trg_mir_incident_deleted before
    delete on halodb.mir_incident
    for each row
begin
    insert into mir_incident_delete_log (
        pk,
        mir_incident_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_incident_delete_log_pk.nextval,
               :old.mir_incident_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_incident_deleted enable;


-- sqlcl_snapshot {"hash":"a481fd810a8d9ca6621881bca9ebe6827da6de79","type":"TRIGGER","name":"TRG_MIR_INCIDENT_DELETED","schemaName":"HALODB","sxml":""}