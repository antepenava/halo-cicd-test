create or replace editionable trigger halodb.trg_meddra_low_level_term_deleted before
    delete on halodb.meddra_low_level_term
    for each row
begin
    insert into meddra_low_level_term_delete_log (
        pk,
        meddra_low_level_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_low_level_term_delete_log_pk.nextval,
               :old.meddra_low_level_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_low_level_term_deleted enable;


-- sqlcl_snapshot {"hash":"d615ea26704265701031e9642f771608d9c2c180","type":"TRIGGER","name":"TRG_MEDDRA_LOW_LEVEL_TERM_DELETED","schemaName":"HALODB","sxml":""}