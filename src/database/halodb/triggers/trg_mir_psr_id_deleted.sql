create or replace editionable trigger halodb.trg_mir_psr_id_deleted before
    delete on halodb.mir_psr_id
    for each row
begin
    insert into mir_psr_id_delete_log (
        pk,
        mir_psr_id_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_psr_id_delete_log_pk.nextval,
               :old.mir_psr_id_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_psr_id_deleted enable;


-- sqlcl_snapshot {"hash":"1e5fcedf228fcaaf527aad23f0196bb112593db4","type":"TRIGGER","name":"TRG_MIR_PSR_ID_DELETED","schemaName":"HALODB","sxml":""}