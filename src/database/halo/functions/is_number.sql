create or replace function halo.is_number (
    p_string in varchar2
) return int is
    v_new_num number;
begin
    v_new_num := to_number ( p_string );
    return 1;
exception
    when value_error then
        return 0;
end is_number;
/


-- sqlcl_snapshot {"hash":"7724b99cad8a2513c68874d34cddb5865f7e1ae8","type":"FUNCTION","name":"IS_NUMBER","schemaName":"HALO","sxml":""}