create or replace editionable trigger halodb.trg_imdrf_deleted before
    delete on halodb.imdrf
    for each row
begin
    insert into imdrf_delete_log (
        pk,
        imdrf_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_imdrf_delete_log_pk.nextval,
               :old.imdrf_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_imdrf_deleted enable;


-- sqlcl_snapshot {"hash":"b73da0a7af3dfd8821c95d49c7c55c1d3ae2fe2b","type":"TRIGGER","name":"TRG_IMDRF_DELETED","schemaName":"HALODB","sxml":""}