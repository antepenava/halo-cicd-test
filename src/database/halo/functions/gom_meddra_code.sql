create or replace function halo.gom_meddra_code (
    p_term varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Finds a MedDRA code based on the text (using flexible search) - returns an LLT code
--                     Priority 1: Direct match
--                     Priroity 2: String is part of the first part of meddra term
-- Input/Output:        
-- Version:            1.0, 2021-02-26 PSP 
------------------------------------------------ 
    l_meddrallt number;
begin
    select
        llt
    into l_meddrallt
    from
        (
            select
                llt_code llt
            from
                (
                    select
                        1 sort,
                        llt_code
                    from
                        meddra_low_level_term
                    where
                        upper(llt_name) = upper(p_term)
                    union all
                    select
                        2,
                        llt_code
                    from
                        meddra_low_level_term
                    where
                        instr(llt_name, p_term) = 1
                )
            order by
                sort asc
        )
    where
        rownum = 1;

    return l_meddrallt;
exception
    when no_data_found then
        return null;
end;
/


-- sqlcl_snapshot {"hash":"804cb711c4fdb7fa3fb4aac41c06dd5cba9bea4c","type":"FUNCTION","name":"GOM_MEDDRA_CODE","schemaName":"HALO","sxml":""}