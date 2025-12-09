-- liquibase formatted sql
-- changeset HALODB:1764329735926 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_adr_safety_report_rfi_field_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_adr_safety_report_rfi_field_deleted.sql:null:35c17064f2836a93ef48217f4d590bb027314c0a:create

create or replace editionable trigger halodb.trg_adr_safety_report_rfi_field_deleted before
    delete on halodb.adr_safety_report_rfi_field
    for each row
begin
    insert into adr_safety_report_rfi_field_delete_log (
        pk,
        adr_safety_report_rfi_field_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_adr_safety_report_rfi_field_delete_log_pk.nextval,
               :old.adr_safety_report_rfi_field_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_adr_safety_report_rfi_field_deleted enable;

