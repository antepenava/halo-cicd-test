create or replace editionable trigger halodb.trg_psr_approval_deleted before
    delete on halodb.psr_approval
    for each row
begin
    insert into psr_approval_delete_log (
        pk,
        psr_approval_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_psr_approval_delete_log_pk.nextval,
               :old.psr_approval_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_psr_approval_deleted enable;


-- sqlcl_snapshot {"hash":"66c137847191bf7d32db4dadf0db5e3e5ba90035","type":"TRIGGER","name":"TRG_PSR_APPROVAL_DELETED","schemaName":"HALODB","sxml":""}