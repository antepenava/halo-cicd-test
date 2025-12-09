-- liquibase formatted sql
-- changeset HALO:1764243454994 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_combo_field_dislay.sql
-- sqlcl_snapshot src/database/halo/functions/gom_combo_field_dislay.sql:null:0bb46bc4969fb50b5f93c8e406945c1610088dd5:create

create or replace function halo.gom_combo_field_dislay (
    p_itemname  in varchar2,
    p_master_id in number default null,
    p_revision  in number default null,
    p_parameter in varchar2 default 'ICSR_TYPE'
) return number is
    l_hide         number := 0;
    l_dev_count    number := 1;  -- this is for now so that fields are shown.  Eventually default should be 0
    l_return_value number := 0;
begin
    select
        to_number(gom_field_display_filter(p_itemname))
    into l_hide
    from
        dual;

    if p_parameter = 'ICSR_TYPE' then
    /* for now 
         select count(*) into l_dev_count
            from gom_process_master m, gom_lv lv
                where m.master_id = P_MASTER_ID
                   and m.revision = P_REVISION
                   and m.master_type = lv.LV_NUMVAL1
                   and lv.LV_REFID = 10 and  lv.LV_NUMVAL2 = 901  and  upper(lv.LV_CHARVAL1) like '% - DEVICE';
        */
        if l_hide = 1 then
            l_hide := l_hide + l_dev_count;
            if l_hide = 1 then
                l_return_value := 0;
            else
                l_return_value := 1;
            end if;

        else
            l_return_value := 1;
        end if;

    end if;

    return l_return_value;
end gom_combo_field_dislay;
/

