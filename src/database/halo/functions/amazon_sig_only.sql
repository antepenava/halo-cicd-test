create or replace function halo.amazon_sig_only (
    p_string in varchar2
) return varchar2 as 
------------------------------------------------ 
-- Purpose:            Return just the signature portion of the Authorization header 
-- Input/Output:       p_string: The string to encrypt (see AWS documentation for specification of the string that must be encrypted in the Authorization header) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
begin
    return substr(
        amazon_signature_sh1(p_string),
        26
    );
end amazon_sig_only;
/


-- sqlcl_snapshot {"hash":"0dce8491182820de239f7374c8ca8063fa71974e","type":"FUNCTION","name":"AMAZON_SIG_ONLY","schemaName":"HALO","sxml":""}