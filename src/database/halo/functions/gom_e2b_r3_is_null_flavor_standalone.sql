create or replace function halo.gom_e2b_r3_is_null_flavor_standalone (
    p_value varchar2
) return number as 
------------------------------------------------ 
-- Purpose:            Checks if a value contains a null-flavor
-- Input/Output:       
-- Changes:            1.0, 12-sep-2020 PSP, HALO 2.3
------------------------------------------------ 

    nf number;
begin
    if p_value is not null then
        select
            count(1)
        into nf
        from
            dual
        where
            p_value in ( 'UNK', 'NI', 'ASKU', 'NASK', 'MSK' );

        return nf;
    else
        return null;
    end if;
end;
/


-- sqlcl_snapshot {"hash":"593f543bc84773dc475f5f257644e9900fd3bd4d","type":"FUNCTION","name":"GOM_E2B_R3_IS_NULL_FLAVOR_STANDALONE","schemaName":"HALO","sxml":""}