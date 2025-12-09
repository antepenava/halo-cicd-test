-- liquibase formatted sql
-- changeset HALO:1764324610184 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_is_app_admin.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_is_app_admin.sql:null:4a1935256f216347b88298ca4052fb8c7ef8e25a:create

create or replace function halo.gom_user_is_app_admin return varchar2 is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the Application Management role 
-- Input/Output:       0 = Not Application Manager, 1 = Application Manager 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    access_type number;
begin 
 -- 0 = no access, 1 = access 
    return nvl(
        v('USER_IS_APP_ADMIN'),
        0
    );
end;
/

