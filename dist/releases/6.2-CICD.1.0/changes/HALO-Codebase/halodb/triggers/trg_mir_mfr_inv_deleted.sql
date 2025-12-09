-- liquibase formatted sql
-- changeset HALODB:1764329848444 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_inv_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_inv_deleted.sql:null:7f718b59c0e5b5b997e6cdcf13e837b8a1966a2c:create

create or replace editionable trigger halodb.trg_mir_mfr_inv_deleted before
    delete on halodb.mir_mfr_investigation
    for each row
begin
    insert into mir_mfr_investigation_delete_log (
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp,
        mir_mfr_investigation_id
    ) values ( :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp,
               :old.mir_mfr_investigation_id );

end;
/

alter trigger halodb.trg_mir_mfr_inv_deleted enable;

