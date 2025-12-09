-- liquibase formatted sql
-- changeset HALODB:1764329851364 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_patient_info_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_patient_info_deleted.sql:null:b8289c4cc0cdc46b202e13b8982cfcff20e43ccf:create

create or replace editionable trigger halodb.trg_mir_patient_info_deleted before
    delete on halodb.mir_patient_info
    for each row
begin
    insert into mir_patient_info_delete_log (
        pk,
        mir_patient_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_patient_info_delete_log_pk.nextval,
               :old.mir_patient_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_patient_info_deleted enable;

