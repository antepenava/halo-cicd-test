create or replace function halo.gom_get_country_region (
    p_country in varchar2 default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            This function returns the region when provided a country 
-- Input/Output:       p_country: Country 
-- Changes:            1.0, 2020-04-15 (PSP) Created (HALO 2.2) 
------------------------------------------------  
    l_result varchar2(4000);
begin
    begin
        select
            region
        into l_result
        from
            view_territories
        where
            territory = p_country;

    exception
        when others then
            null;
    end;

    return l_result;
end;
/


-- sqlcl_snapshot {"hash":"bb8469f2248002803671072e345bd1e487cbe316","type":"FUNCTION","name":"GOM_GET_COUNTRY_REGION","schemaName":"HALO","sxml":""}