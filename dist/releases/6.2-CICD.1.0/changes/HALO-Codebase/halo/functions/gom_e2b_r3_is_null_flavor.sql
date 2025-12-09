-- liquibase formatted sql
-- changeset HALO:1764243458774 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_e2b_r3_is_null_flavor.sql
-- sqlcl_snapshot src/database/halo/functions/gom_e2b_r3_is_null_flavor.sql:null:f272e3c63af3ed70bfefe44b930766ff68f75c4d:create

create or replace function halo.gom_e2b_r3_is_null_flavor (
    p_value      varchar2,
    p_field_name varchar2 default null
) return number as 
/***************************************************************** 
-- Purpose:            Checks if a value contains a null-flavor
-- Input/Output:       
-- Changes:            1.0, 12-Sep-2020 PSP, HALO 2.3
                       1.1, 12-Jun-2025 Amit Kr. / Roshni   HLP-13578 / HALOPV-2522: Added p_field_name, v_allowed_null_flavours parameter to check valid EMA null flavours(HALOPV-2522)  
*****************************************************************/

    nf                      number;
    v_res                   number;
    v_allowed_null_flavours varchar2(255);
    v_free_text             number;
begin
    if p_value is null then
        return null;
    end if;
    if
        p_value is not null
        and p_field_name is null
    then
        select
            count(lv_id)
        into nf
        from
            gom_lv
        where
                lv_refid = 501
            and lv_charval1 = p_value
            and rownum = 1;

        return nf;
    end if;

    begin
        select
            lv_charval2,
            lv_numval2
        into
            v_allowed_null_flavours,
            v_free_text
        from
            gom_lv
        where
                lv_charval1 = p_field_name
            and lv_refid = 102627;

        if v_free_text = 1 then
            return 0;
        else
            select
                count(1)
            into v_res
            from
                (
                    select distinct
                        trim(regexp_substr(
                            upper(v_allowed_null_flavours),
                            '[^,]+',
                            1,
                            level
                        )) val
                    from
                        dual
                    connect by
                        regexp_substr(
                            upper(v_allowed_null_flavours),
                            '[^,]+',
                            1,
                            level
                        ) is not null
                ) x
            where
                val = p_value;

            if v_res > 0 then
                select
                    count(lv_id)
                into nf
                from
                    gom_lv
                where
                        lv_refid = 501
                    and lv_charval1 = p_value
                    and rownum = 1;

                return nf;
            else
                return 0;
            end if;

        end if;

    exception
        when others then
            select
                count(lv_id)
            into nf
            from
                gom_lv
            where
                    lv_refid = 501
                and lv_charval1 = p_value
                and rownum = 1;

            return nf;
    end;

end;
/

