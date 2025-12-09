-- liquibase formatted sql
-- changeset HALO:1764243468042 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_common_profile_value.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_common_profile_value.sql:null:a6e6e342f743c8e37e3edb3e1fdfeb8dbe11ea22:create

create or replace function halo.gom_get_common_profile_value (
    parameter in varchar2,
    key       in varchar2,
    flip      in number default 0
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns a nullvalue from System Configuration Code list 
-- Input/Output:       parameter: Name of the parameter, key: Name of the Key 
--                                flip: If 1, then parameter assumes that the value is provided and returns the key  
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, Added option to get the key from the value 
--                     3.0, PSP 14-07-2020 PSP, Updated to fail if multiple values are present with the same parameter/key combination (HALO 2.2.6) 
------------------------------------------------  
    output gom_lv.lv_charval2%type;
begin
    begin
        if flip = 0 then
            begin -- Lookup value based on Parameter and Key 
                select
                    lv_charval2
                into output
                from
                    gom_lv
                where
                        lv_refid = 45
                    and lower(lv_charval1) = lower(parameter)
                    and lower(lv_charval3) = lower(key); 
        -- See if Default value exists 
            exception
                when no_data_found then
                    begin
                        select
                            lv_charval2
                        into output
                        from
                            gom_lv
                        where
                                lv_refid = 45
                            and lower(lv_charval1) = lower(parameter)
                            and lower(lv_charval3) = lower('DEFAULT');

                    exception
                        when no_data_found then
                            output := null;
                    end;
            end;

        elsif flip = 1 then
            begin 
         -- Lookup value based on Parameter and Value 
                select
                    lv_charval3
                into output
                from
                    gom_lv
                where
                        lv_refid = 45
                    and lower(lv_charval1) = lower(parameter)
                    and lower(lv_charval2) = lower(key);

            exception
                when no_data_found then
                    output := null;
            end;
        end if;
    end;

    return output;
exception
    when others then
        return 'Failed to get value - please check that duplicates are not present';
end;
/

