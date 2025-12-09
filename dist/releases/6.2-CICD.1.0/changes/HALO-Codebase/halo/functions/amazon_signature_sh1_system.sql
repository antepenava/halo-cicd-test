-- liquibase formatted sql
-- changeset HALO:1764243443247 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\amazon_signature_sh1_system.sql
-- sqlcl_snapshot src/database/halo/functions/amazon_signature_sh1_system.sql:null:ca474cfb86c8da75d426507ae5054e1212dcf552:create

create or replace function halo.amazon_signature_sh1_system (
    p_string in varchar2
) return varchar2 as 
------------------------------------------------ 
-- Purpose:            Same as AMAZON_SIGNATIRE_SH1 but for backend calls (using configured system credentials rather than credentials for the current user)  
-- Input/Output:       p_string: The string to encrypt (see AWS documentation for specification of the string that must be encrypted in the Authorization header) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    output_string varchar2(32000);
    encrypted_raw raw(2000); -- stores encrypted binary text 
    decrypted_raw raw(2000); -- stores decrypted binary text 
    key_bytes_raw raw(64); -- stores 256-bit encryption key 
begin
    key_bytes_raw := utl_i18n.string_to_raw(
        gom_decrypt(gom_get_common_profile_value('S3 Integration', 'S3_INTEGRATION_PW')),
        'AL32UTF8'
    );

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
           || gom_decrypt(gom_get_common_profile_value('S3 Integration', 'S3_INTEGRATION_ACCOUNT'))
           || ':'
           || output_string;

exception
    when value_error then
        raise_application_error(-20000, 'Unable to access S3. Please make sure that a valid S3 account is configured for system integration with AWS S3.'
        );
end amazon_signature_sh1_system;
/

