create or replace editionable trigger halodb.trg_meddra_smq_content_deleted before
    delete on halodb.meddra_smq_content
    for each row
begin
    insert into meddra_smq_content_delete_log (
        pk,
        meddra_smq_content_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_content_delete_log_pk.nextval,
               :old.meddra_smq_content_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_content_deleted enable;


-- sqlcl_snapshot {"hash":"c96c53c9879610c61f895e9b25c0f7b6d8d25819","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_CONTENT_DELETED","schemaName":"HALODB","sxml":""}