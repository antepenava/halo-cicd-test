-- liquibase formatted sql
-- changeset HALO:1764324110255 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_lov_sql.sql
-- sqlcl_snapshot src/database/halo/functions/get_lov_sql.sql:null:5b0c09bcfcd838f1a8811914f44bf7e0f5102b29:create

create or replace function halo.get_lov_sql (
    p_item in varchar2
) return varchar2 is
    l_sql     varchar2(4000);
    l_lovname varchar2(200);
begin
    select
        lov_definition,
        lov_named_lov
    into
        l_sql,
        l_lovname
    from
        apex_application_page_items
    where
            upper(item_name) = p_item
        and application_id = nvl(
            v('APP_ID'),
            100
        );
   
   -- Handle static values
    if l_lovname = 'CHECKBOX'
    or l_lovname = 'CHECKBOX_NO_DISPLAY_VALUE' then
        l_sql := 'select ''Checked'' a, 1 b from dual';
    elsif l_lovname = 'YESNO' then
        l_sql := 'select ''Yes'' a, 1 b from dual union all select ''No'' a, 0 b from dual';
    elsif l_lovname = 'YESNONA' then
        l_sql := 'select ''Yes'' a, 1 b from dual union all select ''No'' a, 0 b from dual union all select ''NA'' a, 2 b from dual';
    end if;

    return l_sql;
exception
    when no_data_found then
        return null;
end;
/

