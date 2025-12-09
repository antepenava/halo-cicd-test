-- liquibase formatted sql
-- changeset HALO:1764246475485 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_comm_import_log_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_comm_import_log_proc.sql:null:a8fd7d16196b1b88ff7a2c466b62afdbb29d9951:create

create or replace procedure halo.gom_device_comm_import_log_proc (
    p_batch_id      number,
    p_inc_number    varchar2,
    p_comm_version  number,
    p_master_id     number,
    p_revision      number,
    p_import_status varchar2,
    p_error_message clob,
    p_version_json  clob,
    p_doc_json      clob
) as
    pragma autonomous_transaction;
begin
    insert into gom_device_comm_import_log (
        batch_id,
        inc_number,
        comm_version,
        master_id,
        revision,
        import_status,
        error_message,
        version_json,
        doc_json,
        import_date
    ) values ( p_batch_id,
               p_inc_number,
               p_comm_version,
               p_master_id,
               p_revision,
               p_import_status,
               p_error_message,
               p_version_json,
               p_doc_json,
               sysdate );

    commit;
end gom_device_comm_import_log_proc;
/

