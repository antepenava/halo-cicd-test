-- liquibase formatted sql
-- changeset HALO:1764246096890 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_meddra_soundex_r3.sql
-- sqlcl_snapshot src/database/halo/functions/gom_meddra_soundex_r3.sql:null:6b580a0377482e67b17d4a0efe227475c89a60cb:create

create or replace function halo.gom_meddra_soundex_r3 (
    p_term      varchar2,
    p_translate number default 0,
    p_soundex   number default 1,
    p_language  varchar2 default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Finds a MedDRA code based on the text (using flexible search) - returns an LLT code
--                     Priority 1: Direct match
--                     Priroity 2: String is part of the first part of meddra term
--                     Priority 3: Soundex match
-- Input/Output:        
-- Version:            1.0, 2021-02-26 PSP 
------------------------------------------------ 
    l_meddrallt number := null;
    l_term      varchar2(500) := p_term;
begin 
    -- Direct hit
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
                            upper(llt_name) = upper(l_term)
                        union all
                        select
                            2,
                            llt_code
                        from
                            meddra_low_level_term
                        where
                            instr(
                                upper(llt_name),
                                upper(l_term)
                            ) = 1
                    )
                order by
                    sort asc
            )
        where
            rownum = 1;

    exception
        when others then
            null;
    end;
/* -- POC
    -- Via synonym
    if l_medDRALLT is null then
        begin
            select LLT_CODE into l_medDRALLT 
            from MEDDRA_LLT_SYNONYMS 
            where UPPER(LLT_SYNONYM) = UPPER(l_term)
            and (LLT_NAME_LANGUAGE = P_LANGUAGE OR P_LANGUAGE IS NULL OR LLT_NAME_LANGUAGE IS NULL)
            and rownum = 1;
            exception when others then null;
        end;
    end if;
*/
    -- Translate    
    if
        p_translate = 1
        and l_meddrallt is null
    then
        l_term := gom_translate_ws(l_term);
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
                                upper(llt_name) = upper(l_term)
                            union all
                            select
                                2,
                                llt_code
                            from
                                meddra_low_level_term
                            where
                                instr(
                                    upper(llt_name),
                                    upper(l_term)
                                ) = 1
                        )
                    order by
                        sort asc
                )
            where
                rownum = 1;

        exception
            when others then
                null;
        end;

    end if;
    -- Fuzzy
    if
        p_soundex = 1
        and l_meddrallt is null
    then
        begin
            select
                llt_code
            into l_meddrallt
            from
                meddra_low_level_term
            where
                soundex(llt_name) = soundex(l_term);

        exception
            when others then
                null;
        end;
    end if;

    return l_meddrallt;
exception
    when no_data_found then
        return null;
end;
/

