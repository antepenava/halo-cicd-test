create or replace function halo.set_key_value (
    p_key   varchar2,
    p_value varchar2
) return varchar2 is
    v_result varchar2(2000);
begin
    execute immediate 'SELECT JSON_VALUE(:1,''$.'
                      || p_value
                      || ''') FROM DUAL'
    into v_result
        using p_key;
    return v_result;
end;
/


-- sqlcl_snapshot {"hash":"c3b8ca04b811aaecf47418181b5b8f3edd5fc442","type":"FUNCTION","name":"SET_KEY_VALUE","schemaName":"HALO","sxml":""}