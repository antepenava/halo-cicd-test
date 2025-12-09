create or replace editionable trigger halodb.trg_meddra_hlt_pref_comp_deleted before
    delete on halodb.meddra_hlt_pref_comp
    for each row
begin
    insert into meddra_hlt_pref_comp_delete_log (
        pk,
        meddra_hlt_pref_comp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hlt_pref_comp_delete_log_pk.nextval,
               :old.meddra_hlt_pref_comp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hlt_pref_comp_deleted enable;


-- sqlcl_snapshot {"hash":"bff9357fb72eeed5f0eafdae6befd6d688405f65","type":"TRIGGER","name":"TRG_MEDDRA_HLT_PREF_COMP_DELETED","schemaName":"HALODB","sxml":""}