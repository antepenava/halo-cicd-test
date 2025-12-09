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


-- sqlcl_snapshot {"hash":"b907c4fa78df58acabc740e1636275809b2ff175","type":"FUNCTION","name":"GOM_USER_IS_WORKFLOW_ADMIN","schemaName":"HALO","sxml":""}