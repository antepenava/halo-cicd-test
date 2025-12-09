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


-- sqlcl_snapshot {"hash":"df3fc8673ce064b7044a556130137fb4e2a5c6dc","type":"FUNCTION","name":"GOM_USER_IS_WORKFLOW_ADMIN_SKIP","schemaName":"HALO","sxml":""}