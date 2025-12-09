-- liquibase formatted sql
-- changeset HALO:1764246483634 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_proc_icsr_json_import_log.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_proc_icsr_json_import_log.sql:null:20314c9f353e15454205d7e94c3540e61338db0b:create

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

