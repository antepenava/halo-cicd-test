-- liquibase formatted sql
-- changeset HALO:1764246455998 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_adr_comm_import_log_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_adr_comm_import_log_proc.sql:null:cd6d2467e299d4935f5b230262ab0d80a2c14a8a:create

create or replace procedure halo.gom_adr_comm_import_log_proc (
    p_batch_id      number,
    p_adr_number    number,
    p_adr_version   number,
    p_master_id     number,
    p_revision      number,
    p_import_status varchar2,
    p_error_message clob,
    p_version_json  clob,
    p_doc_json      clob
) as
    pragma autonomous_transaction;
begin
    insert into gom_adr_comm_import_log (
        batch_id,
        adr_number,
        adr_version,
        master_id,
        revision,
        import_status,
        error_message,
        version_json,
        doc_json,
        import_date
    ) values ( p_batch_id,
               p_adr_number,
               p_adr_version,
               p_master_id,
               p_revision,
               p_import_status,
               p_error_message,
               p_version_json,
               p_doc_json,
               sysdate );

    commit;
end gom_adr_comm_import_log_proc;
/

