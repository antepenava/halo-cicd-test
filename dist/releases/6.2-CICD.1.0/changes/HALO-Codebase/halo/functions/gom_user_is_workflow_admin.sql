-- liquibase formatted sql
-- changeset HALO:1764324610419 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_is_workflow_admin.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_is_workflow_admin.sql:null:b907c4fa78df58acabc740e1636275809b2ff175:create

create or replace function halo.gom_user_is_workflow_admin return number is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the WORKFLOW MANAGER - Complete workflow role 
-- Input/Output:       0 = Not WORKFLOW ADMIN, 1 = WORKFLOW ADMIN 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    access_type number;
begin
    return nvl(
        v('USER_IS_WORKFLOW_ADMIN'),
        0
    );
end;
/

