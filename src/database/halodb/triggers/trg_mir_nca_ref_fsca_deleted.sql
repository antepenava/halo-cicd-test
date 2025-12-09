create or replace editionable trigger halodb.trg_mir_nca_ref_fsca_deleted before
    delete on halodb.mir_nca_ref_fsca
    for each row
begin
    insert into mir_nca_ref_fsca_delete_log (
        pk,
        mir_nca_ref_fsca_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_nca_ref_fsca_delete_log_pk.nextval,
               :old.mir_nca_ref_fsca_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_nca_ref_fsca_deleted enable;


-- sqlcl_snapshot {"hash":"8e0a2d6b1c08c9c88397da1803f74a3647afccf9","type":"TRIGGER","name":"TRG_MIR_NCA_REF_FSCA_DELETED","schemaName":"HALODB","sxml":""}