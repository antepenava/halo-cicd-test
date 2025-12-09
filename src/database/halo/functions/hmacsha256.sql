create or replace function halo.hmacsha256 (
    p_data varchar2,
    p_key  raw
) return raw as
    data_raw      raw(1000);
    encrypted_raw raw(1000);
begin
    data_raw := utl_i18n.string_to_raw(p_data, 'AL32UTF8');
    encrypted_raw := dbms_crypto.mac(
        src => data_raw,
        typ => dbms_crypto.hmac_sh256,
        key => p_key
    );

    return encrypted_raw;
end;
/


-- sqlcl_snapshot {"hash":"75b3085de1c4a38404153caed06206de2e7c725d","type":"FUNCTION","name":"HMACSHA256","schemaName":"HALO","sxml":""}