-- liquibase formatted sql
-- changeset HALO:1764246102770 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\is_eea_country.sql
-- sqlcl_snapshot src/database/halo/functions/is_eea_country.sql:null:eb3a81ff27cc0ab75e5bd283b9c35a5b46be8b6d:create

create or replace function halo.is_eea_country (
    country in varchar2
) return number is
    check_result number := 0;
begin
    if country is not null then
        select
            count(*)
        into check_result
        from
            view_territories
        where
                upper(iso2char) = upper(country)
            and region_id = 1;

    end if;

    return check_result;
end;
/

