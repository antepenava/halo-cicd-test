create or replace editionable trigger halodb.trg_gom_collection_x_prd_deleted before
    delete on halodb.gom_collection_x_prd
    for each row
begin
    insert into gom_collection_x_prd_delete_log (
        pk,
        gom_collection_x_prd_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_collection_x_prd_delete_log_pk.nextval,
               :old.gom_collection_x_prd_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_collection_x_prd_deleted enable;


-- sqlcl_snapshot {"hash":"093ccbf5b4aef33c9dc66d70e00569bd2787ddb9","type":"TRIGGER","name":"TRG_GOM_COLLECTION_X_PRD_DELETED","schemaName":"HALODB","sxml":""}