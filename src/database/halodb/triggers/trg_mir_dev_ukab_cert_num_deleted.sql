create or replace editionable trigger halodb.trg_mir_dev_ukab_cert_num_deleted before
    delete on halodb.mir_dev_ukab_cert_num
    for each row
begin
    insert into mir_dev_ukab_cert_num_delete_log (
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp,
        mir_dev_ukab_cert_num_id
    ) values ( :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp,
               :old.mir_dev_ukab_cert_num_id );

end;
/

alter trigger halodb.trg_mir_dev_ukab_cert_num_deleted enable;


-- sqlcl_snapshot {"hash":"0b799b06f18f92443c04c090d29ef55f45a4e4b9","type":"TRIGGER","name":"TRG_MIR_DEV_UKAB_CERT_NUM_DELETED","schemaName":"HALODB","sxml":""}