create or replace editionable trigger halodb.trg_meddra_intl_ord_deleted before
    delete on halodb.meddra_intl_ord
    for each row
begin
    insert into meddra_intl_ord_delete_log (
        pk,
        meddra_intl_ord_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_intl_ord_delete_log_pk.nextval,
               :old.meddra_intl_ord_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_intl_ord_deleted enable;


-- sqlcl_snapshot {"hash":"7e2c6339a9beb5e3ffe38a77fe7ddd102b9c6a69","type":"TRIGGER","name":"TRG_MEDDRA_INTL_ORD_DELETED","schemaName":"HALODB","sxml":""}