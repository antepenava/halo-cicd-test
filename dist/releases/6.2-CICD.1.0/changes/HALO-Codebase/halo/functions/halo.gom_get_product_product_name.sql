-- liquibase formatted sql
-- changeset HALO:1764246102582 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\halo.gom_get_product_product_name.sql
-- sqlcl_snapshot src/database/halo/functions/halo.gom_get_product_product_name.sql:null:bcde79be4e4bea85f84845bcb4c9419d836daccf:create

create or replace function halo."HALO.GOM_GET_PRODUCT_PRODUCT_NAME" (
    multivaluestring in varchar2
) return varchar2 is
    result_titles varchar2(4000);
begin
    -- Use a SQL query to parse and concatenate the titles
    select
        listagg(master_title, ',') within group(
        order by
            master_id
        )
    into result_titles
    from
        gom_process_master
    where
        master_id in (
            select
                to_number(regexp_substr(multivaluestring, '[^:]+', 1, level))
            from
                dual
            connect by
                regexp_substr(multivaluestring, '[^:]+', 1, level) is not null
        );

    return result_titles;
end;
/

