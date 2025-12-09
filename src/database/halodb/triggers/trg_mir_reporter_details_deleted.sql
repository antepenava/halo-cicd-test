create or replace editionable trigger halodb.trg_mir_reporter_details_deleted before
    delete on halodb.mir_reporter_details
    for each row
begin
    insert into mir_reporter_details_delete_log (
        pk,
        mir_reporter_details_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_reporter_details_delete_log_pk.nextval,
               :old.mir_reporter_details_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_reporter_details_deleted enable;


-- sqlcl_snapshot {"hash":"36fef34ce4896240304f9f21e780d470e6cb390d","type":"TRIGGER","name":"TRG_MIR_REPORTER_DETAILS_DELETED","schemaName":"HALODB","sxml":""}