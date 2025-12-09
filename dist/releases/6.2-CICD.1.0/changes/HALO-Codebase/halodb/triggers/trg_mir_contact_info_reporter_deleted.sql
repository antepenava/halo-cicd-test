-- liquibase formatted sql
-- changeset HALODB:1764329835866 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_contact_info_reporter_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_contact_info_reporter_deleted.sql:null:feba2cb5698b3680e8448cf844e8f484386a0d99:create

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

