-- liquibase formatted sql
-- changeset HALO:1764243443747 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\aws_url_encode.sql
-- sqlcl_snapshot src/database/halo/functions/aws_url_encode.sql:null:95cc551f87fda5962f2b3a19c8361061039f456a:create

create or replace function halo.aws_url_encode (
    p_string in varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Return encoded URLs to match AWS requirements - blanks must be encoded with %20 and "/" with %2F 
-- Input/Output:       p_string: URL to encode 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, PSP, Updated to replace "/" with "%2F" [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     3.0, PSP, HALO 2.2 Exception handling added 
------------------------------------------------ 
    encoded_string varchar2(4000);
begin
    encoded_string := replace(p_string, ' ', '%20');
    encoded_string := replace(encoded_string, '/', '%2F');
    return encoded_string;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'AWS_URL_ENCODE', 4,
                                 'ERROR: Error in AWS_URL_ENCODE - Unable to encode '
                                 || p_string
                                 || '. '
                                 || sqlerrm);

        return null;
end;
/

