-- liquibase formatted sql
-- changeset HALO:1764324610276 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_is_nullification_admin.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_is_nullification_admin.sql:null:5d4ef9f175b9e424171e420993cf3788baad9cc9:create

create or replace function halo.gom_user_is_nullification_admin return number is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the NULLIFICATION ROLE  
-- Input/Output:       0 = Not NULLIFICATION ROLE, 1 = NULLIFICATION ROLE 
-- Version:            1.0, 2019-10-03 (PSP) 
------------------------------------------------  
    access_type number;
begin
    return nvl(
        v('USER_IS_NULLIFICATION_ADMIN'),
        0
    );
end;
/

