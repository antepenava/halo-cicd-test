create or replace editionable trigger halodb.trg_meddra_hlgt_pref_term_deleted before
    delete on halodb.meddra_hlgt_pref_term
    for each row
begin
    insert into meddra_hlgt_pref_term_delete_log (
        pk,
        meddra_hlgt_pref_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hlgt_pref_term_delete_log_pk.nextval,
               :old.meddra_hlgt_pref_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hlgt_pref_term_deleted enable;


-- sqlcl_snapshot {"hash":"84094df427e63bcc5718cb2ee36b131081e43e20","type":"TRIGGER","name":"TRG_MEDDRA_HLGT_PREF_TERM_DELETED","schemaName":"HALODB","sxml":""}