-- liquibase formatted sql
-- changeset HALO:1764243451766 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\getawsv4signature.sql
-- sqlcl_snapshot src/database/halo/functions/getawsv4signature.sql:null:4dbb974da32078dbb54ecaf1ccfed40c734fbf56:create

create or replace function halo.getawsv4signature (
    p_key         varchar2,
    p_ds          varchar2,
    p_region      varchar2,
    p_servicename varchar2
) return raw as

    key_raw     raw(2000);
    ds_raw      raw(2000);
    region_raw  raw(2000);
    service_raw raw(2000);
    sign_raw    raw(2000);
begin
    key_raw := utl_i18n.string_to_raw('AWS4' || p_key, 'AL32UTF8');
    ds_raw := hmacsha256(p_ds, key_raw);
    region_raw := hmacsha256(p_region, ds_raw);
    service_raw := hmacsha256(p_servicename, region_raw);
    sign_raw := hmacsha256('aws4_request', service_raw);
    return sign_raw;
end;
/

