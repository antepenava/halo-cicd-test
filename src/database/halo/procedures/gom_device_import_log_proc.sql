create or replace procedure halo.gom_device_import_log_proc (
    p_batch_id      number,
    p_inc_number    varchar2,
    p_version       number,
    p_master_id     number,
    p_revision      number,
    p_import_status varchar2,
    p_error_message clob,
    p_version_json  clob,
    p_doc_json      clob
) as
    pragma autonomous_transaction;
begin
    insert into gom_device_import_log (
        batch_id,
        inc_number,
        version,
        master_id,
        revision,
        import_status,
        error_message,
        version_json,
        doc_json,
        import_date
    ) values ( p_batch_id,
               p_inc_number,
               p_version,
               p_master_id,
               p_revision,
               p_import_status,
               p_error_message,
               p_version_json,
               p_doc_json,
               sysdate );

    commit;
end gom_device_import_log_proc;
/


-- sqlcl_snapshot {"hash":"5a0bd950fb04dbf406413a793e5ee293e48d6a23","type":"PROCEDURE","name":"GOM_DEVICE_IMPORT_LOG_PROC","schemaName":"HALO","sxml":""}