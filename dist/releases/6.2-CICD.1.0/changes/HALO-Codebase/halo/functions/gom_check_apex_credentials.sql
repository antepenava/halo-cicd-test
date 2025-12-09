-- liquibase formatted sql
-- changeset HALO:1764243452626 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_check_apex_credentials.sql
-- sqlcl_snapshot src/database/halo/functions/gom_check_apex_credentials.sql:null:6bfd78c3cc208bf5d2645bedd503d2f29be1e474:create

create or replace function halo.gom_check_apex_credentials (
    p_username in varchar2,
    p_password in varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Check username and password against the APEX user table. This function requires a custom function under the APEX schema to be created (halo_check_credentials) 
-- Input/Output:       p_username: User name to check 
--                     p_password: Password to check 
--                     1 = access, 0 = no access 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    result number;
begin
    result := apex_240100.halo_check_credentials(
        upper(p_username),
        p_password,
        v('OWNER')
    );

    if nvl(result, 0) != 1 then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_CHECK_APEX_CREDENTIALS', 4,
                                 'ERROR: GOM_CHECK_APEX_CREDENTIALS: Credential verification for user '
                                 || p_username
                                 || ' failed.');

    end if;

    return result;
end;
/

