-- liquibase formatted sql
-- changeset HALO:1764246103164 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\onedrive_url_encode.sql
-- sqlcl_snapshot src/database/halo/functions/onedrive_url_encode.sql:null:c942212540e1eb83002a9b4cf0f7821733dcebea:create

create or replace function halo.onedrive_url_encode (
    p_string in varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Return encoded URLs to match ONEDRIVE requirements 
-- Input/Output:       p_string: URL to encode 
-- Version:            1.0, 2020-07-26 
-- Changes:            1.0, Created (PSP) HALO 2.2.X 
------------------------------------------------ 
    encoded_string varchar2(4000);
begin
    encoded_string := replace(p_string, ' ', '%20');
    encoded_string := replace(encoded_string, '#', '%23');
    encoded_string := replace(encoded_string, '/', '%23');
    encoded_string := replace(encoded_string, '\', '%23');
    encoded_string := replace(encoded_string, '*', '%23');
    encoded_string := replace(encoded_string, '<', '%23');
    encoded_string := replace(encoded_string, '>', '%23');
    encoded_string := replace(encoded_string, '?', '%23');
    encoded_string := replace(encoded_string, ':', '%23');
    encoded_string := replace(encoded_string, '*', '%23');
    return encoded_string;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'AWS_ONEDRIVE_ENCODE', 4,
                                 'ERROR: Error in AWS_ONEDRIVE_ENCODE - Unable to encode '
                                 || p_string
                                 || '. '
                                 || sqlerrm);

        return null;
end;
/

