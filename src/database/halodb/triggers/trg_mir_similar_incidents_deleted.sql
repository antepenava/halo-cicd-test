create or replace editionable trigger halodb.trg_mir_similar_incidents_deleted before
    delete on halodb.mir_similar_incidents
    for each row
begin
    insert into mir_similar_incidents_delete_log (
        pk,
        mir_similar_incidents_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_similar_incidents_delete_log_pk.nextval,
               :old.mir_similar_incidents_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_similar_incidents_deleted enable;


-- sqlcl_snapshot {"hash":"6c19342c5be0a3ea9b5a399cdef0fd5293c7018a","type":"TRIGGER","name":"TRG_MIR_SIMILAR_INCIDENTS_DELETED","schemaName":"HALODB","sxml":""}