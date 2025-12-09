create or replace package halo.amazon_secrets authid current_user as ------------------------------------------------ 
-- Purpose:            Holds two constants used S3 integration credentials 
-- Input/Output:       1 = access, 0 = no access 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    g_aws_id constant varchar2(20) := v('S3_BUCKET_ID');
    g_aws_key constant varchar2(40) := v('S3_BUCKET_SECRET');
end amazon_secrets;
/


-- sqlcl_snapshot {"hash":"81f2b3e6bb335febe654117437d8bb0782fad595","type":"PACKAGE_SPEC","name":"AMAZON_SECRETS","schemaName":"HALO","sxml":""}