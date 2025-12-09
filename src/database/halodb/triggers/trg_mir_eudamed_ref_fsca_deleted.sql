create or replace editionable trigger halodb.trg_mir_eudamed_ref_fsca_deleted before
    delete on halodb.mir_eudamed_ref_fsca
    for each row
begin
    insert into mir_eudamed_ref_fsca_delete_log (
        pk,
        mir_eudamed_ref_fsca_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_eudamed_ref_fsca_delete_log_pk.nextval,
               :old.mir_eudamed_ref_fsca_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_eudamed_ref_fsca_deleted enable;


-- sqlcl_snapshot {"hash":"883b0313419037e3c692c980ec7d4e209a74b779","type":"TRIGGER","name":"TRG_MIR_EUDAMED_REF_FSCA_DELETED","schemaName":"HALODB","sxml":""}