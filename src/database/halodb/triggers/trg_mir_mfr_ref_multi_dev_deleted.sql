create or replace editionable trigger halodb.trg_mir_mfr_ref_multi_dev_deleted before
    delete on halodb.mir_mfr_ref_multi_dev
    for each row
begin
    insert into mir_mfr_ref_multi_dev_delete_log (
        pk,
        mir_mfr_ref_multi_dev_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_mfr_ref_multi_dev_delete_log_pk.nextval,
               :old.mir_mfr_ref_multi_dev_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_mfr_ref_multi_dev_deleted enable;


-- sqlcl_snapshot {"hash":"db495316c2b662fc4abc0fdca4198f33aad93663","type":"TRIGGER","name":"TRG_MIR_MFR_REF_MULTI_DEV_DELETED","schemaName":"HALODB","sxml":""}