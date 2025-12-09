-- liquibase formatted sql
-- changeset HALO:1764243459241 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_encrypt.sql
-- sqlcl_snapshot src/database/halo/functions/gom_encrypt.sql:null:fe8331979916e96266e9329d0c3690374384044a:create

create or replace function halo.gom_encrypt (
    inputstring in varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Used to encrypt strings (e.g. to protect passwords stored in the database). Uses a hardcoded key (OBS: DO NOT EXPOSE THIS FUNCTION PUBLICLY) 
-- Input/Output:       inputstring: text string to encrypt, returns encrypted string 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    encrypted_raw   raw(2000);             -- stores encrypted binary text 
    key_bytes_raw   raw(32);               -- stores 256-bit encryption key 
    encryption_type pls_integer :=          -- total encryption type 
     dbms_crypto.encrypt_aes256 + dbms_crypto.chain_cbc + dbms_crypto.pad_pkcs5;
    iv_raw          raw(16);
begin
    key_bytes_raw := '09EC5281E922D211258AEB93D25023929EA65EDB955B597330086A70253A35F4';
    iv_raw := 'A4BDA52A8D4372B02CE8AF921B184EDA';
    encrypted_raw := dbms_crypto.encrypt(
        src => utl_i18n.string_to_raw(inputstring, 'AL32UTF8'),
        typ => encryption_type,
        key => key_bytes_raw,
        iv  => iv_raw
    );

    return encrypted_raw;
end;
/

