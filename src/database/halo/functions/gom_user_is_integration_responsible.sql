create or replace function halo.gom_user_is_integration_responsible return varchar2 is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the Interface/Integration role 
-- Input/Output:       0 = Not Application Manager, 1 = Application Manager 
-- Version:            1.0, 2019-09-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    access_type number;
begin 
 -- 0 = no access, 1 = access 
    return nvl(
        v('USER_IS_INTEGRATION_USER'),
        0
    );
end;
/


-- sqlcl_snapshot {"hash":"dda4287a97623cbb7c4604c381ed02d873dcdebc","type":"FUNCTION","name":"GOM_USER_IS_INTEGRATION_RESPONSIBLE","schemaName":"HALO","sxml":""}