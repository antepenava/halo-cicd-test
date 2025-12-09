-- liquibase formatted sql
-- changeset HALODB:1764329856570 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_reporter_details_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_reporter_details_deleted.sql:null:ad8105d5a593259566bfefe3c3a1c4be247d9759:create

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

