create or replace editionable trigger halodb.trg_mir_eudamed_ref_multi_dev_deleted before
    delete on halodb.mir_eudamed_ref_multi_dev
    for each row
begin
    insert into mir_eudamed_ref_multi_dev_delete_log (
        pk,
        mir_eudamed_ref_multi_dev_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_eudamed_ref_multi_dev_delete_log_pk.nextval,
               :old.mir_eudamed_ref_multi_dev_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_eudamed_ref_multi_dev_deleted enable;


-- sqlcl_snapshot {"hash":"fc48451434b6d3db083d939b62b37be11cfc5612","type":"TRIGGER","name":"TRG_MIR_EUDAMED_REF_MULTI_DEV_DELETED","schemaName":"HALODB","sxml":""}