create or replace editionable trigger halodb.trg_mir_psr_deleted before
    delete on halodb.mir_psr
    for each row
begin
    insert into mir_psr_delete_log (
        pk,
        mir_psr_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_psr_delete_log_pk.nextval,
               :old.mir_psr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_psr_deleted enable;


-- sqlcl_snapshot {"hash":"699c4f53fa09e387ffc8707ee11c0ab82fb76fcb","type":"TRIGGER","name":"TRG_MIR_PSR_DELETED","schemaName":"HALODB","sxml":""}