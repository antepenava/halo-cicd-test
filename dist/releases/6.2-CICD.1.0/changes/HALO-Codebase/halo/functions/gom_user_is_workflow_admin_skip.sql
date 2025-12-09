-- liquibase formatted sql
-- changeset HALO:1764324610475 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_is_workflow_admin_skip.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_is_workflow_admin_skip.sql:null:df3fc8673ce064b7044a556130137fb4e2a5c6dc:create

create or replace function halo.gom_user_is_workflow_admin_skip return number is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the WORKFLOW MANAGER - Skip step role 
-- Input/Output:       0 = Not WORKFLOW ADMIN, 1 = WORKFLOW ADMIN 
-- Version:            1.0, 2019-10-03 (PSP) 
------------------------------------------------  
    access_type number;
begin
    return nvl(
        v('USER_IS_WORKFLOW_ADMIN_SKIP'),
        0
    );
end;
/

