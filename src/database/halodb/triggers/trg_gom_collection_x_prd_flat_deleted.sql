create or replace editionable trigger halodb.trg_gom_collection_x_prd_flat_deleted before
    delete on halodb.gom_collection_x_prd_flat
    for each row
begin
    insert into gom_collection_x_prd_flat_delete_log (
        pk,
        gom_collection_x_prd_flat_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_collection_x_prd_flat_delete_log_pk.nextval,
               :old.gom_collection_x_prd_flat_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_collection_x_prd_flat_deleted enable;


-- sqlcl_snapshot {"hash":"95adf91058961d0ced618b3a738872c50e91def9","type":"TRIGGER","name":"TRG_GOM_COLLECTION_X_PRD_FLAT_DELETED","schemaName":"HALODB","sxml":""}