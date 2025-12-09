create or replace editionable trigger halodb.trg_sae_batch_deleted before
    delete on halodb.sae_batch
    for each row
begin
    insert into sae_batch_delete_log (
        pk,
        sae_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_sae_batch_delete_log_pk.nextval,
               :old.sae_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_sae_batch_deleted enable;


-- sqlcl_snapshot {"hash":"8fca29365f249b8416c4bd9d7b534f3dc8399b3d","type":"TRIGGER","name":"TRG_SAE_BATCH_DELETED","schemaName":"HALODB","sxml":""}