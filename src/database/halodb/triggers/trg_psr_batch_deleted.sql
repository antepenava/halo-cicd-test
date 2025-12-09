create or replace editionable trigger halodb.trg_psr_batch_deleted before
    delete on halodb.psr_batch
    for each row
begin
    insert into psr_batch_delete_log (
        pk,
        psr_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_psr_batch_delete_log_pk.nextval,
               :old.psr_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_psr_batch_deleted enable;


-- sqlcl_snapshot {"hash":"d2e457e06b39d70d18b37fe864e5803cb2590c9b","type":"TRIGGER","name":"TRG_PSR_BATCH_DELETED","schemaName":"HALODB","sxml":""}