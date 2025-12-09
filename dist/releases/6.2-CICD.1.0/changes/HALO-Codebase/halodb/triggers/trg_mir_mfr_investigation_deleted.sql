-- liquibase formatted sql
-- changeset HALODB:1764329848958 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_investigation_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_investigation_deleted.sql:null:4ac96bfe8dd436417d04d0f93205196e7294cb0e:create

create or replace editionable trigger halodb.trg_mir_mfr_investigation_deleted before
    delete on halodb.mir_mfr_investigation
    for each row
begin
    insert into mir_mfr_investigation_delete_log (
        pk,
        mir_mfr_investigation_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_mfr_investigation_delete_log_pk.nextval,
               :old.mir_mfr_investigation_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_mfr_investigation_deleted enable;

