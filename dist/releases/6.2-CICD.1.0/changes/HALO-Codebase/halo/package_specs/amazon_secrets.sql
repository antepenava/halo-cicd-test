-- liquibase formatted sql
-- changeset HALO:1764324896496 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\amazon_secrets.sql
-- sqlcl_snapshot src/database/halo/package_specs/amazon_secrets.sql:null:81f2b3e6bb335febe654117437d8bb0782fad595:create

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

