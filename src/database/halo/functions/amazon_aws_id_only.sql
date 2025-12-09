create or replace function halo.amazon_aws_id_only return varchar2 as 
------------------------------------------------ 
-- Purpose:            Returns the Amazon ID of the current session  
-- Input/Output:       p_string: The string to encrypt (see AWS documentation for specification of the string that must be encrypted in the Authorization header) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
begin
    return amazon_secrets.g_aws_id;
end;
/


-- sqlcl_snapshot {"hash":"65ed45e2380f2a46274e1d98a52bafda9f2bbdae","type":"FUNCTION","name":"AMAZON_AWS_ID_ONLY","schemaName":"HALO","sxml":""}