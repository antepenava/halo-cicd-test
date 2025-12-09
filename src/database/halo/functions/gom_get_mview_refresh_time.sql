create or replace function halo.gom_get_mview_refresh_time (
    p_mvire_name in varchar2
) return date is
begin
    return halodb.gom_get_mview_refresh_time(p_mvire_name => p_mvire_name);
exception
    when others then
        return null;
end gom_get_mview_refresh_time;
/


-- sqlcl_snapshot {"hash":"0a05f136ceccfcd67c82facfde2b04ed4bfd0df7","type":"FUNCTION","name":"GOM_GET_MVIEW_REFRESH_TIME","schemaName":"HALO","sxml":""}