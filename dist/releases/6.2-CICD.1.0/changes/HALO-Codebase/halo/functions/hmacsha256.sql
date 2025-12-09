-- liquibase formatted sql
-- changeset HALO:1764246102680 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\hmacsha256.sql
-- sqlcl_snapshot src/database/halo/functions/hmacsha256.sql:null:75b3085de1c4a38404153caed06206de2e7c725d:create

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

