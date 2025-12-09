create or replace editionable trigger halodb.trg_mir_dev_ukab_id_num_deleted before
    delete on halodb.mir_dev_ukab_id_num
    for each row
begin
    insert into mir_dev_ukab_id_num_delete_log (
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp,
        mir_dev_ukab_id_num_id
    ) values ( :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp,
               :old.mir_dev_ukab_id_num_id );

end;
/

alter trigger halodb.trg_mir_dev_ukab_id_num_deleted enable;


-- sqlcl_snapshot {"hash":"aa790afec0000d3560f793f2fba2e0f300dfb456","type":"TRIGGER","name":"TRG_MIR_DEV_UKAB_ID_NUM_DELETED","schemaName":"HALODB","sxml":""}