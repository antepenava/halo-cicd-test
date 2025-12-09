create or replace function halo.gom_get_product_product_name (
    multivaluestring in varchar2
) return varchar2 is
    result_titles varchar2(4000);
begin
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


-- sqlcl_snapshot {"hash":"920a0e98ad95f9ad234f0030ebc3dcafdc12675a","type":"FUNCTION","name":"GOM_GET_PRODUCT_PRODUCT_NAME","schemaName":"HALO","sxml":""}