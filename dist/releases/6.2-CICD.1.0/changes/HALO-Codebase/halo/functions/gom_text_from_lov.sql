-- liquibase formatted sql
-- changeset HALO:1764246099510 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_text_from_lov.sql
-- sqlcl_snapshot src/database/halo/functions/gom_text_from_lov.sql:null:53b6e53f3df4938538ce8669f35558201d6283ad:create

create or replace function halo.gom_text_from_lov (
    p_text_value    in varchar2,
    p_lov_named_lov in varchar2,
    p_if_null       in varchar2 default null,
    p_lov_sql       in varchar2 default null
) return varchar2 is
------------------------------------------------
-- Purpose:            HALO implementation of the APEX TEXT_FROM_LOV - handles the issue that APEX LOV function cannot run backend
-- Input/Output:       p_text_value: Textual value
--                     p_lov_named_lov: Name of the code list
-- Version:            1.0
-- Changes:            2020-11-22 PSP, Created
--                     2021-05-13 PSP, Added p_lov_sql 
--                     2022-11-30 PSP, https://insife.atlassian.net/browse/HLP-2992, Default return value updated 
--                     2024-07-18 MM, https://insife.atlassian.net/browse/HLP-8868 ,  Condition has been added to split multiple values exist in a field of LOV to split and then concatenated 
------------------------------------------------ 
    l_lov_sql           varchar2(4000) := p_lov_sql;
    l_decode_value      varchar2(4000);
    l_app_id            number := gom_get_common_profile_value('Core config', 'Application Id');
    l_decode_sql_values varchar2(4000) := null;
begin
    if l_lov_sql is null then
        begin
            select
                list_of_values_query
            into l_lov_sql
            from
                apex_application_lovs lov
            where
                    list_of_values_name = p_lov_named_lov
                and application_id = l_app_id;

        exception
            when no_data_found then
                l_lov_sql := null;
        end;
    end if;

    if p_lov_named_lov = 'CHECKBOX'
    or p_lov_named_lov = 'CHECKBOX_NO_DISPLAY_VALUE' then
        l_lov_sql := 'select ''Checked'' a, 1 b from dual';
    elsif p_lov_named_lov = 'YESNO' then
        l_lov_sql := 'select ''Yes'' a, 1 b from dual union all select ''No'' a, 0 b from dual';
    elsif p_lov_named_lov = 'YESNONA' then
        l_lov_sql := 'select ''Yes'' a, 1 b from dual union all select ''No'' a, 0 b from dual union all select ''NA'' a, 2 b from dual'
        ;
    end if;

    if p_text_value is not null then
        begin
            -- IF Multiple values are selected in LOV 
            if ( instr(p_text_value, ':') > 0 ) then
                begin 
                    --- Split and (:) separated  then concatenated
                    for p_lov_named_lov in (
                        select distinct
                            trim(regexp_substr(
                                upper(p_text_value),
                                '[^:]+',
                                1,
                                level
                            )) val
                        from
                            dual
                        connect by
                            regexp_substr(
                                upper(p_text_value),
                                '[^:]+',
                                1,
                                level
                            ) is not null
                    ) loop
                        l_decode_sql_values :=
                            case
                                when l_decode_sql_values is not null then
                                    l_decode_sql_values
                                    || ':'
                                    || apex_item.text_from_lov_query(p_lov_named_lov.val, l_lov_sql, null)
                                else
                                    apex_item.text_from_lov_query(p_lov_named_lov.val, l_lov_sql, null)
                            end;
                    end loop;

                    l_decode_value := l_decode_sql_values;
                end;
                -- End of the functionality
            else
                -- Else the code used to work like this 
                l_decode_value := apex_item.text_from_lov_query(p_text_value, l_lov_sql, null);
            end if;

        exception
            when others then
                l_decode_value := p_text_value; -- return the original value without decoding
        end;
    else
        l_decode_value := p_text_value; -- No LOV provided - just return the input value
    end if;

    return l_decode_value;
exception
    when others then
        return 'Unable to decode the code list value '
               || p_text_value
               || ' for code list '
               || p_lov_named_lov;
end;
/

