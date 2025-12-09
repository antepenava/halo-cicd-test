create or replace function halo.gom_get_local_timestamp (
    p_timestring   in varchar2,
    p_formatstring varchar2
) return timestamp is
    p_localtimestamp timestamp;
begin
    select
        to_timestamp_tz(p_timestring, p_formatstring) at time zone dbtimezone
    into p_localtimestamp
    from
        dual;

    return p_localtimestamp;
exception
    when others then
        return null;
end;
/


-- sqlcl_snapshot {"hash":"866cc588b513479b712a84a2541480501b3a88d7","type":"FUNCTION","name":"GOM_GET_LOCAL_TIMESTAMP","schemaName":"HALO","sxml":""}