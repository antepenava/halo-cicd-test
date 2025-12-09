-- liquibase formatted sql
-- changeset HALO:1764246101065 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_valid_email.sql
-- sqlcl_snapshot src/database/halo/functions/gom_valid_email.sql:null:92b1df5e2ae381cf887dd375bf9331889a62ea97:create

create or replace function halo.gom_valid_email (
    p_email varchar2
) return number is
------------------------------------------------ 
-- Purpose:           This function validates an email address and returns tr1ue if the email is valid - 0 if it is not valid
-- Input/Output:      
--                    p_email: Mail address to validated
-- Changes:           1.0, 2021-10-25 Created (tool function)
--                    2.0, 2023-03-21 Updated regexp to allow character _ in the first part of the email address
--                    3.0, 2024-05-15 PSP https://insife.atlassian.net/browse/HLP-9150, changed length of valid domain to 255
--                                         
------------------------------------------------ 
begin
    return
        case
            when regexp_like ( p_email,
                               '^[A-Za-z.-]+[A-Za-z0-9._-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,255}$' ) then
                1
            else
                0
        end;
end;
/

