-- liquibase formatted sql
-- changeset HALO:1764243468643 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_item_label.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_item_label.sql:null:0e51900020dc8c11ab417f98f0c0cb471d0fe399:create

create or replace function halo.gom_get_item_label (
    p_item_name in varchar2
) return varchar2 as
    l_label   varchar2(500);
    l_app_id  number;
    l_page_id number;
begin
    l_app_id := gom_get_common_profile_value('Core config', 'Application Id');
    l_page_id := substr(p_item_name,
                        2,
                        instr(p_item_name, '_') - 2);

    select
        label
    into l_label
    from
        apex_application_page_items
    where
            application_id = l_app_id
        and page_id = l_page_id
        and item_name = p_item_name;

    return l_label;
exception
    when others then
        return null;
end;
/

