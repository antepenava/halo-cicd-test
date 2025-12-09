-- liquibase formatted sql
-- changeset HALO:1764324610369 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_is_user_admin_ro.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_is_user_admin_ro.sql:null:13d6d63ce4b050c367be84cef948c91f2ff0a9d5:create

create or replace function halo.gom_user_is_user_admin_ro return number is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the USER ADMIN role as readonly 
-- Input/Output:       0 = Not USER ADMIN RO, 1 = USER ADMIN RO
-- Version:            1.0, 2023-01-23 
-- Changes:            1.0, Created (JD) 
------------------------------------------------  
    access_type number;
begin 
 -- 0 = no access, 1 = access 
    return nvl(
        v('USER_IS_USER_ADMIN_RO'),
        0
    );
end;
/

