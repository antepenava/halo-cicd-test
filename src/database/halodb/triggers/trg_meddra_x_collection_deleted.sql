create or replace editionable trigger halodb.trg_meddra_x_collection_deleted before
    delete on halodb.meddra_x_collection
    for each row
begin
    insert into meddra_x_collection_delete_log (
        pk,
        collection_id,
        collection_revision,
        meddra_x_collection_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_x_collection_delete_log_pk.nextval,
               :old.collection_id,
               :old.collection_revision,
               :old.meddra_x_collection_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_x_collection_deleted enable;


-- sqlcl_snapshot {"hash":"0941f21307ed4a35f6c97e94db6464cc29d3eee3","type":"TRIGGER","name":"TRG_MEDDRA_X_COLLECTION_DELETED","schemaName":"HALODB","sxml":""}