create or replace editionable trigger halodb.trg_meddra_to_icd_load_deleted before
    delete on halodb.meddra_to_icd_load
    for each row
begin
    insert into meddra_to_icd_load_delete_log (
        pk,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_to_icd_load_delete_log_pk.nextval,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_to_icd_load_deleted enable;


-- sqlcl_snapshot {"hash":"a5acfde78539a48e31b259ed548111bfad192a8c","type":"TRIGGER","name":"TRG_MEDDRA_TO_ICD_LOAD_DELETED","schemaName":"HALODB","sxml":""}