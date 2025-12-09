create or replace editionable trigger halodb.trg_meddra_smq_config_deleted before
    delete on halodb.meddra_smq_config
    for each row
begin
    insert into meddra_smq_config_delete_log (
        pk,
        meddra_smq_config_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_config_delete_log_pk.nextval,
               :old.meddra_smq_config_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_config_deleted enable;


-- sqlcl_snapshot {"hash":"b90bc5f2fcdce24a8415c79810e02d1128453e55","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_CONFIG_DELETED","schemaName":"HALODB","sxml":""}