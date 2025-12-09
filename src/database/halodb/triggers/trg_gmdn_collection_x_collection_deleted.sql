create or replace editionable trigger halodb.trg_gmdn_collection_x_collection_deleted before
    delete on halodb.gmdn_collection_x_collection
    for each row
begin
    insert into gmdn_collection_x_collection_delete_log (
        pk,
        gmdn_collection_x_collection_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_collection_x_collection_delete_log_pk.nextval,
               :old.gmdn_collection_x_collection_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_collection_x_collection_deleted enable;


-- sqlcl_snapshot {"hash":"fc63fd2ead7bc9edac0d1a15faf9641b59aab4eb","type":"TRIGGER","name":"TRG_GMDN_COLLECTION_X_COLLECTION_DELETED","schemaName":"HALODB","sxml":""}