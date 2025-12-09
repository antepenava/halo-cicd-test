-- liquibase formatted sql
-- changeset HALO:1764246558257 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_write_log.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_write_log.sql:null:50d32f7d8bb6dda68db9373d34eda3abe1009bb2:create

create or replace procedure halo.gom_write_log (
    error_desc in clob,
    p_username in varchar2 default null
) is
  ------------------------------------------------  
  -- Purpose:            Write to the HALO application log file. The common switch "Extended Logging" controls if information is logged. 
  --                     To define a log write call as info (= excluded for non-extended logging) the text sent to this function should be prefixed with "INFO:" 
  -- Input/Output:       error_desc: Error text to write to the log file, p_username 
  -- Version:            1.0, 2018-02-03 
  -- Changes:            1.0, Created (PSP) 
  --                     2.0, Updated to use the general DB logger (this procedure is kept for legacy purposes) 
  --                     2.1, p_username input parameter added
  --                     2.2, DAL: Simplified and cleaned
  ------------------------------------------------ 
    l_log_level number;
begin
    if gom_get_common_profile_value('Application configuration', 'Extended Logging') <> 'DISABLED' then
        l_log_level := 1;
    else
        l_log_level := 4;
    end if;

    halo_db_logger.write_log('General application logging',
                             nvl(p_username, 'HALO'),
                             null,
                             '[See log details]',
                             l_log_level,
                             error_desc);

end;
/

