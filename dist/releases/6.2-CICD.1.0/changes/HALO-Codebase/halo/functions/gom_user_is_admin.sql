-- liquibase formatted sql
-- changeset HALO:1764324610134 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_is_admin.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_is_admin.sql:null:3f3129e61daf483967c5836cef00a507a3ca2d19:create

create or replace function halo.gom_user_is_admin return number is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the Global Admin role 
-- Input/Output:       0 = Not Global Admin, 1 = Global Admin 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    access_type number;
begin
    return nvl(
        v('USER_IS_ADMIN'),
        0
    );
end;
/

