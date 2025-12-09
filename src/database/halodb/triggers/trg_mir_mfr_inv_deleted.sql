create or replace editionable trigger halodb.trg_mir_mfr_inv_deleted before
    delete on halodb.mir_mfr_investigation
    for each row
begin
    insert into mir_mfr_investigation_delete_log (
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp,
        mir_mfr_investigation_id
    ) values ( :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp,
               :old.mir_mfr_investigation_id );

end;
/

alter trigger halodb.trg_mir_mfr_inv_deleted enable;


-- sqlcl_snapshot {"hash":"9135b0403775cefd462f4231d4c4a81791c62354","type":"TRIGGER","name":"TRG_MIR_MFR_INV_DELETED","schemaName":"HALODB","sxml":""}