-- liquibase formatted sql
-- changeset HALO:1764246101483 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_validate_select_stmt.sql
-- sqlcl_snapshot src/database/halo/functions/gom_validate_select_stmt.sql:null:2e6b347bd5ebff60299884c990588ac5d4c3a973:create

create or replace function halo.gom_validate_select_stmt (
    sqlstmt in varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            checks that an SQL statement does not contain invalid or illegal statements and words (preventing sql injection)
-- Input/Output:       inputstring: text string to validate
-- Version:            1.0, 12-11-2021 (PSP) 
--                     2.0, 27-03-2023 (PSP) Updated to allow ; - https://insife.atlassian.net/browse/HLP-4309

--                      
------------------------------------------------ 
    l_is_valid number;
begin
    if
        -- Ensure that no illegal characters are present (stop SQL Injections) 
        lower(substr(sqlstmt, 1, 6)) = 'select'
        and instr(
            lower(sqlstmt),
            'encrypt'
        ) = 0
        and instr(
            lower(sqlstmt),
            'decrypt'
        ) = 0
        and sqlstmt is not null
    then
        return 1;
    else
        return 0;
    end if;
end;
/

