create or replace function halo.gom_decode_yesno (
    p_value number
) return varchar2 as
    l_decoded varchar2(100);
begin
    if p_value = 1 then
        return 'Yes';
    elsif p_value = 0 then
        return 'No';
    else
        return null;
    end if;
end;
/


-- sqlcl_snapshot {"hash":"5a10192d1ab7d37cba63f807fd6e92d4d085f695","type":"FUNCTION","name":"GOM_DECODE_YESNO","schemaName":"HALO","sxml":""}