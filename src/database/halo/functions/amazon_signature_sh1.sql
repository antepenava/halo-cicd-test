create or replace function halo.amazon_signature_sh1 (
    p_string in varchar2
) return varchar2 as 
------------------------------------------------ 
-- Purpose:            Returns the authorization signature for AWS webservice calls (used in the Authorization header of requests)  
-- Input/Output:       p_string: The string to encrypt (see AWS documentation for specification of the string that must be encrypted in the Authorization header) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    output_string varchar2(32000);
    encrypted_raw raw(2000); -- stores encrypted binary text 
    decrypted_raw raw(2000); -- stores decrypted binary text 
    key_bytes_raw raw(64); -- stores 256-bit encryption key 
begin
    key_bytes_raw := utl_i18n.string_to_raw(amazon_secrets.g_aws_key, 'AL32UTF8');
    decrypted_raw := utl_i18n.string_to_raw(p_string, 'AL32UTF8');
    encrypted_raw := dbms_crypto.mac(
        src => decrypted_raw,
        typ => dbms_crypto.hmac_sh1,
        key => key_bytes_raw
    );

    output_string := utl_i18n.raw_to_char(
        utl_encode.base64_encode(encrypted_raw),
        'AL32UTF8'
    );
    return 'AWS'
           || ' '
           || amazon_secrets.g_aws_id
           || ':'
           || output_string;
end amazon_signature_sh1;
/


-- sqlcl_snapshot {"hash":"8d7dec61a59f6c4c4e025fc482929b4311e88a3c","type":"FUNCTION","name":"AMAZON_SIGNATURE_SH1","schemaName":"HALO","sxml":""}