create or replace editionable trigger halodb.trg_mir_fsca_deleted before
    delete on halodb.mir_fsca
    for each row
begin
    insert into mir_fsca_delete_log (
        pk,
        mir_fsca_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_fsca_delete_log_pk.nextval,
               :old.mir_fsca_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_fsca_deleted enable;


-- sqlcl_snapshot {"hash":"fe72d142e16c25591e99ef5305a3f50376abe96c","type":"TRIGGER","name":"TRG_MIR_FSCA_DELETED","schemaName":"HALODB","sxml":""}