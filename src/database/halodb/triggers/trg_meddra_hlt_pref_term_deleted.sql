create or replace editionable trigger halodb.trg_meddra_hlt_pref_term_deleted before
    delete on halodb.meddra_hlt_pref_term
    for each row
begin
    insert into meddra_hlt_pref_term_delete_log (
        pk,
        meddra_hlt_pref_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hlt_pref_term_delete_log_pk.nextval,
               :old.meddra_hlt_pref_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hlt_pref_term_deleted enable;


-- sqlcl_snapshot {"hash":"fe99c2332684bb17de0825e745c7d14c298ba4e5","type":"TRIGGER","name":"TRG_MEDDRA_HLT_PREF_TERM_DELETED","schemaName":"HALODB","sxml":""}