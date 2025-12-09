create or replace editionable trigger halodb.trg_mir_mfr_ref_fsca_deleted before
    delete on halodb.mir_mfr_ref_fsca
    for each row
begin
    insert into mir_mfr_ref_fsca_delete_log (
        pk,
        mir_mfr_ref_fsca_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_mfr_ref_fsca_delete_log_pk.nextval,
               :old.mir_mfr_ref_fsca_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_mfr_ref_fsca_deleted enable;


-- sqlcl_snapshot {"hash":"1746a768ae6ac2de3ebd8735807217d6a939149a","type":"TRIGGER","name":"TRG_MIR_MFR_REF_FSCA_DELETED","schemaName":"HALODB","sxml":""}