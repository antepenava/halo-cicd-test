create or replace function halo.gom_user_is_user_admin return number is 
------------------------------------------------ 
-- Purpose:            Check if current user subscribes to the USER ADMIN role 
-- Input/Output:       0 = Not USER ADMIN, 1 = USER ADMIN 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    access_type number;
begin 
 -- 0 = no access, 1 = access 
    return nvl(
        v('USER_IS_USER_ADMIN'),
        0
    );
end;
/


-- sqlcl_snapshot {"hash":"8683aaa80647954933226cf715b3bf582ec7cc53","type":"FUNCTION","name":"GOM_USER_IS_USER_ADMIN","schemaName":"HALO","sxml":""}