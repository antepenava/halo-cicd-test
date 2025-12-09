create or replace editionable trigger halodb.trg_meddra_smq_x_pt_deleted before
    delete on halodb.meddra_smq_x_pt
    for each row
begin
    insert into meddra_smq_x_pt_delete_log (
        pk,
        meddra_smq_x_pt_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_x_pt_delete_log_pk.nextval,
               :old.meddra_smq_x_pt_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_x_pt_deleted enable;


-- sqlcl_snapshot {"hash":"b742d8c4cd5756776a30f42a12df9eec2f8fa07f","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_X_PT_DELETED","schemaName":"HALODB","sxml":""}