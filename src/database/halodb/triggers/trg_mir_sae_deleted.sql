create or replace editionable trigger halodb.trg_mir_sae_deleted before
    delete on halodb.mir_sae
    for each row
begin
    insert into mir_sae_delete_log (
        pk,
        mir_sae_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_sae_delete_log_pk.nextval,
               :old.mir_sae_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_sae_deleted enable;


-- sqlcl_snapshot {"hash":"80ab1ddf4eb85290335d3138183e05d06dce27bd","type":"TRIGGER","name":"TRG_MIR_SAE_DELETED","schemaName":"HALODB","sxml":""}