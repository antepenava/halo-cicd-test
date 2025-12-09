-- liquibase formatted sql
-- changeset HALODB:1764329735856 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_adr_safety_report_rfi_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_adr_safety_report_rfi_deleted.sql:null:b78211373f8c8c13d1ef8d2162c979c8bcf867a8:create

create or replace editionable trigger halodb.trg_adr_safety_report_rfi_deleted before
    delete on halodb.adr_safety_report_rfi
    for each row
begin
    insert into adr_safety_report_rfi_delete_log (
        pk,
        adr_safety_report_rfi_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_adr_safety_report_rfi_delete_log_pk.nextval,
               :old.adr_safety_report_rfi_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_adr_safety_report_rfi_deleted enable;

