-- liquibase formatted sql
-- changeset HALO:1764329068621 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_form_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_page_form_overview.sql:null:369bccdf2966afd17ef658648f5860e5f0b99207:create

create or replace force editionable view halo.view_page_form_overview (
    workflow,
    page,
    region,
    label,
    description,
    listname,
    item,
    width,
    display_sequence,
    type,
    source,
    list
) as
    select distinct
        wf_name,
        page,
        region,
        label,
        description,
        listname,
        item,
        width,
        display_sequence,
        type,
        source,
        list
    from
        (
            select distinct
                wf_name,
                region,
                page,
                item,
                case
                    when instr(label, '&P') > 0 then
                        '[Dynamic]'
                    else
                        label
                end label,
                description,
                type,
                source,
                list,
                width,
                listname,
                display_sequence
            from
                (
                    select
                        gom_wf.wf_name,
                        nvl(ai.region, 'na')        region,
                        ai.page_id
                        || ' - '
                        || ai.page_name             page,
                        nvl(ai.item_name, 'na')     item,
                        nvl(ai.label, 'na')         label,
                        case
                            when instr(ai.item_help_text, '_CHILD_') > 0 then
                                nvl(gf.help_text, 'Not available')
                            else
                                nvl(ai.item_help_text,
                                    nvl(ai.inline_help_text, 'Not applicable'))
                        end                         description,
                        nvl(display_as, 'na')       type,
                        nvl(ai.item_source, 'na')   source,
                        nvl(ai.lov_named_lov, 'na') list,
                        nvl(
                            to_char(ai.item_element_max_length),
                            'na'
                        )                           width,
                        nvl(gi.listname, 'na')      listname,
                        ai.display_sequence
                    from
                        apex_application_page_items ai
                        left join view_task_actions ga
                        join gom_wf_task_actions gta
                        join gom_wf_tasks gt
                        join gom_wf on gom_wf.wf_id = gt.wf_id on gt.wf_task_id = gta.wf_task_id on gta.wf_task_action_id = ga.action_id
                        on ga.page_id = ai.page_id
                        left join gom_list_value_names        gi on instr(
                            upper(ai.lov_definition),
                            upper('LV_REFID = '
                                  || listid || ' ')
                        ) > 0
                                                             or instr(
                            upper(ai.lov_definition),
                            upper('LV_REFID = '
                                  || listid || ')')
                        ) > 0
                        left join gom_field_configurations    gf on ai.page_id = gf.item_page_id
                                                                 and ai.item_name = gf.item_name
                    where
                        ai.display_as not in ( 'Hidden' )
                        and ai.application_id = v('APP_ID')
                    order by
                        ai.page_id asc,
                        ai.region,
                        ai.display_sequence asc
                )
        )
    order by
        1 asc;

