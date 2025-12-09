create or replace editionable trigger halodb.trg_gom_master_metadata_deleted before
    delete on halodb.gom_master_metadata
    for each row
begin
    insert into gom_master_metadata_delete_log (
        pk,
        gom_master_metadata_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_master_metadata_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_master_metadata_deleted enable;


-- sqlcl_snapshot {"hash":"0b09b421b5ca58488fdb3c735adf22c6b611404e","type":"TRIGGER","name":"TRG_GOM_MASTER_METADATA_DELETED","schemaName":"HALODB","sxml":""}