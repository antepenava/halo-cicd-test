create or replace editionable trigger halodb.trg_meddra_hierarchy_deleted before
    delete on halodb.meddra_hierarchy
    for each row
begin
    insert into meddra_hierarchy_delete_log (
        pk,
        meddra_hierarchy_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hierarchy_delete_log_pk.nextval,
               :old.meddra_hierarchy_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hierarchy_deleted enable;


-- sqlcl_snapshot {"hash":"31466e9c83e3b58ee6cf8e45e0731550f586c5c4","type":"TRIGGER","name":"TRG_MEDDRA_HIERARCHY_DELETED","schemaName":"HALODB","sxml":""}