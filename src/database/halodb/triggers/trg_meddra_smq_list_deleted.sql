create or replace editionable trigger halodb.trg_meddra_smq_list_deleted before
    delete on halodb.meddra_smq_list
    for each row
begin
    insert into meddra_smq_list_delete_log (
        pk,
        meddra_smq_list_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_list_delete_log_pk.nextval,
               :old.meddra_smq_list_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_list_deleted enable;


-- sqlcl_snapshot {"hash":"a6fee7e577b718381e28ae37be219b7b1c76823a","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_LIST_DELETED","schemaName":"HALODB","sxml":""}