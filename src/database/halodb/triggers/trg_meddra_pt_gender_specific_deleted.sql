create or replace editionable trigger halodb.trg_meddra_pt_gender_specific_deleted before
    delete on halodb.meddra_pt_gender_specific
    for each row
begin
    insert into meddra_pt_gender_specific_delete_log (
        pk,
        meddra_pt_gender_specific_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_pt_gender_specific_delete_log_pk.nextval,
               :old.meddra_pt_gender_specific_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_pt_gender_specific_deleted enable;


-- sqlcl_snapshot {"hash":"3e4bfad23e642d60c0aa74ca9bb4aad09b5cc88b","type":"TRIGGER","name":"TRG_MEDDRA_PT_GENDER_SPECIFIC_DELETED","schemaName":"HALODB","sxml":""}