create or replace editionable trigger halodb.trg_trend_batch_deleted before
    delete on halodb.trend_batch
    for each row
begin
    insert into trend_batch_delete_log (
        pk,
        trend_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_trend_batch_delete_log_pk.nextval,
               :old.trend_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_trend_batch_deleted enable;


-- sqlcl_snapshot {"hash":"675b0316b1f5d1eade7e806fb839b51a3623c586","type":"TRIGGER","name":"TRG_TREND_BATCH_DELETED","schemaName":"HALODB","sxml":""}