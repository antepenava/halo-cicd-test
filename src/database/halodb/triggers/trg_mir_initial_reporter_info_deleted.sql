create or replace editionable trigger halodb.trg_mir_initial_reporter_info_deleted before
    delete on halodb.mir_initial_reporter_info
    for each row
begin
    insert into mir_initial_reporter_info_delete_log (
        pk,
        mir_initial_reporter_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_initial_reporter_info_delete_log_pk.nextval,
               :old.mir_initial_reporter_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_initial_reporter_info_deleted enable;


-- sqlcl_snapshot {"hash":"4d8a80113a140ce4c464a54ed6b5e33f371f76b2","type":"TRIGGER","name":"TRG_MIR_INITIAL_REPORTER_INFO_DELETED","schemaName":"HALODB","sxml":""}