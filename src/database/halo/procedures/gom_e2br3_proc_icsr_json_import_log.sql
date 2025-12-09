create or replace procedure halo.gom_e2br3_proc_icsr_json_import_log (
    p_type           varchar2,
    p_module         varchar2,
    p_data           clob,
    p_entertprise_id varchar2 
    
/* ------------------------------------------------ 
-- Purpose:            Logging the JSON TEXT import from ARISG to HALO 2.3 operations
-- Input/Output:       N/A 
-- Version:            1.0, 2020-08-10 
-- Changes:            1.0, Created (SHK)
                       1.1, Added columns name in insert statement.
------------------------------------------------  */
) as
begin
    gom_set_session_tz;
    insert into gom_e2br3_icsr_json_import_log (
        record_date,
        type,
        module,
        data,
        entertprise_id
    ) values ( systimestamp,
               p_type,
               p_module,
               p_data,
               p_entertprise_id );

    commit;
end gom_e2br3_proc_icsr_json_import_log;
/


-- sqlcl_snapshot {"hash":"20314c9f353e15454205d7e94c3540e61338db0b","type":"PROCEDURE","name":"GOM_E2BR3_PROC_ICSR_JSON_IMPORT_LOG","schemaName":"HALO","sxml":""}