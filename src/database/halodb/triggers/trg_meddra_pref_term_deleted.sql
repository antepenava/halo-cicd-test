create or replace editionable trigger halodb.trg_meddra_pref_term_deleted before
    delete on halodb.meddra_pref_term
    for each row
begin
    insert into meddra_pref_term_delete_log (
        pk,
        meddra_pref_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_pref_term_delete_log_pk.nextval,
               :old.meddra_pref_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_pref_term_deleted enable;


-- sqlcl_snapshot {"hash":"b4e2576b892f3d73e8f41362f4b4972cc971eab3","type":"TRIGGER","name":"TRG_MEDDRA_PREF_TERM_DELETED","schemaName":"HALODB","sxml":""}