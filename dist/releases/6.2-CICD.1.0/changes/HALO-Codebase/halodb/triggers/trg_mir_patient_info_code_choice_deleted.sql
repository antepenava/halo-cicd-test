-- liquibase formatted sql
-- changeset HALODB:1764329851194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_patient_info_code_choice_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_patient_info_code_choice_deleted.sql:null:175189fd680caf5fc8a534b8cb46e920b92ec7a4:create

create or replace editionable trigger halodb.trg_mir_patient_info_code_choice_deleted before
    delete on halodb.mir_patient_info_code_choice
    for each row
begin
    insert into mir_patient_info_code_choice_delete_log (
        pk,
        mir_patient_info_code_choice_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_patient_info_code_choice_delete_log_pk.nextval,
               :old.mir_patient_info_code_choice_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_patient_info_code_choice_deleted enable;

