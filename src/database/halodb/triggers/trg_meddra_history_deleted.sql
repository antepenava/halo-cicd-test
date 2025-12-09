create or replace editionable trigger halodb.trg_meddra_history_deleted before
    delete on halodb.meddra_history
    for each row
begin
    insert into meddra_history_delete_log (
        pk,
        meddra_history_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_history_delete_log_pk.nextval,
               :old.meddra_history_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_history_deleted enable;


-- sqlcl_snapshot {"hash":"72a1494c643f721ff35f473b216eb09ad6f48860","type":"TRIGGER","name":"TRG_MEDDRA_HISTORY_DELETED","schemaName":"HALODB","sxml":""}