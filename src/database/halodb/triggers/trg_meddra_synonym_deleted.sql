create or replace editionable trigger halodb.trg_meddra_synonym_deleted before
    delete on halodb.meddra_synonym
    for each row
begin
    insert into meddra_synonym_delete_log (
        pk,
        meddra_synonym_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_synonym_delete_log_pk.nextval,
               :old.meddra_synonym_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_synonym_deleted enable;


-- sqlcl_snapshot {"hash":"a11ad97a126038e20e5b73678571c27e99105e49","type":"TRIGGER","name":"TRG_MEDDRA_SYNONYM_DELETED","schemaName":"HALODB","sxml":""}