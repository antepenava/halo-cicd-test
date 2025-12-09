create or replace editionable trigger halodb.trg_gmdn_x_collection_deleted before
    delete on halodb.gmdn_x_collection
    for each row
begin
    insert into gmdn_x_collection_delete_log (
        pk,
        gmdn_x_collection_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_x_collection_delete_log_pk.nextval,
               :old.gmdn_x_collection_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_x_collection_deleted enable;


-- sqlcl_snapshot {"hash":"6a0d2e42ae7086f57c4003ce67279b070278f9c6","type":"TRIGGER","name":"TRG_GMDN_X_COLLECTION_DELETED","schemaName":"HALODB","sxml":""}