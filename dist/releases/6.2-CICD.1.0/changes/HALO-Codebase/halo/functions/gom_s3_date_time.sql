-- liquibase formatted sql
-- changeset HALO:1764324608593 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_s3_date_time.sql
-- sqlcl_snapshot src/database/halo/functions/gom_s3_date_time.sql:null:06f996768ca0b802db3c5fc32762fb8dd32d5b84:create

create or replace function halo.gom_s3_date_time return varchar2 is 
------------------------------------------------ 
-- Purpose:            Get the date/time format required for AWS S3 webservice calls (used in the Date request header) 
-- Input/Output:       N/A 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
begin
    return to_char(current_date + 0 / 24, 'Dy, DD Mon YYYY HH24:MI:SS')
           || ' GMT';
end;
/

