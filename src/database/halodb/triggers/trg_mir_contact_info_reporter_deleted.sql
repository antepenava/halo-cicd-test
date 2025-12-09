create or replace editionable trigger halodb.trg_mir_contact_info_reporter_deleted before
    delete on halodb.mir_contact_info_reporter
    for each row
begin
    insert into mir_contact_info_reporter_delete_log (
        pk,
        mir_contact_info_reporter_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_contact_info_reporter_delete_log_pk.nextval,
               :old.mir_contact_info_reporter_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_contact_info_reporter_deleted enable;


-- sqlcl_snapshot {"hash":"4ede951db54f548d3d54b5a6dd083b3c467558fe","type":"TRIGGER","name":"TRG_MIR_CONTACT_INFO_REPORTER_DELETED","schemaName":"HALODB","sxml":""}