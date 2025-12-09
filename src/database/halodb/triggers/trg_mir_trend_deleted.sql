create or replace editionable trigger halodb.trg_mir_trend_deleted before
    delete on halodb.mir_trend
    for each row
begin
    insert into mir_trend_delete_log (
        pk,
        mir_trend_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_trend_delete_log_pk.nextval,
               :old.mir_trend_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_trend_deleted enable;


-- sqlcl_snapshot {"hash":"0b8915d0c81725b90305fc8a0a6533e64c0c7a1e","type":"TRIGGER","name":"TRG_MIR_TREND_DELETED","schemaName":"HALODB","sxml":""}