create or replace editionable trigger halodb.trg_meddra_full_deleted before
    delete on halodb.meddra_full
    for each row
begin
    insert into meddra_full_delete_log (
        pk,
        meddra_full_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_full_delete_log_pk.nextval,
               :old.meddra_full_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_full_deleted enable;


-- sqlcl_snapshot {"hash":"f3e088e54263a68c50d936f82fb2c7aae0d2e642","type":"TRIGGER","name":"TRG_MEDDRA_FULL_DELETED","schemaName":"HALODB","sxml":""}