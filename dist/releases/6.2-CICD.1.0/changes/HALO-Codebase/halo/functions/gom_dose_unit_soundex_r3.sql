-- liquibase formatted sql
-- changeset HALO:1764243457919 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_dose_unit_soundex_r3.sql
-- sqlcl_snapshot src/database/halo/functions/gom_dose_unit_soundex_r3.sql:null:3ece550ca4852630a41c86cb9a4f7c46074cf6df:create

create or replace function halo.gom_dose_unit_soundex_r3 (
    p_dose_text varchar
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Finds a UCUM dose unit (flexible search - best match returned) 
-- Input/Output:        
-- Version:            1.0, 2021-02-26 PSP 
------------------------------------------------ 
    l_unit varchar2(200);
begin
    select
        ucum
    into l_unit
    from
        (
        -- 1:1 match ignoring case
            select
                lv_charval1 ucum
            from
                (
                    select
                        1 sort,
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 513
                        and ( upper(lv_charval1) = upper(p_dose_text) )
         -- 1:1 match after removing [] - ignoring case
                    union all
                    select
                        2 sort,
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 513
                        and ( replace(
                            replace(
                                upper(lv_charval1),
                                '[',
                                ''
                            ),
                            ']',
                            ''
                        ) = upper(p_dose_text) )
         -- Soundex match on display value
                    union all
                    select
                        3,
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 513
                        and ( soundex(lv_charval2) = soundex(p_dose_text) )
         -- Soundex match on ucum code
                    union all
                    select
                        4,
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 513
                        and ( soundex(lv_charval1) = soundex(p_dose_text) )
                )
            order by
                sort asc
        )
    where
        rownum = 1;

    return l_unit;
exception
    when no_data_found then
        return null;
end;
/

