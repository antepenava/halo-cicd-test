-- liquibase formatted sql
-- changeset HALO:1764243457763 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_decrypt.sql
-- sqlcl_snapshot src/database/halo/functions/gom_decrypt.sql:null:91433c521b37c8e091be4106e4de86b44b2f1ced:create

create or replace function halo.gom_decrypt (
    inputstring in varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Used to decrypt strings (e.g. to protect passwords stored in the database). Uses a hardcoded key (OBS: DO NOT EXPOSE THIS FUNCTION PUBLICLY) 
-- Input/Output:       inputstring: text string to decrypt, returns decrypted string 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    decrypted_raw   raw(2000);             -- stores decrypted binary text 
    key_bytes_raw   raw(32);               -- stores 256-bit encryption key 
    encryption_type pls_integer :=          -- total encryption type 
     dbms_crypto.encrypt_aes256 + dbms_crypto.chain_cbc + dbms_crypto.pad_pkcs5;
    iv_raw          raw(16);
begin
    if inputstring is not null then
        key_bytes_raw := '09EC5281E922D211258AEB93D25023929EA65EDB955B597330086A70253A35F4';
        iv_raw := 'A4BDA52A8D4372B02CE8AF921B184EDA';
        decrypted_raw := dbms_crypto.decrypt(
            src => inputstring,
            typ => encryption_type,
            key => key_bytes_raw,
            iv  => iv_raw
        );

        return utl_i18n.raw_to_char(decrypted_raw, 'AL32UTF8');
    else
        return null;
    end if;
end;
/

