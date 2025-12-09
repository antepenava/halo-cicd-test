-- liquibase formatted sql
-- changeset HALO:1764329012529 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_keyword_overview.sql
-- sqlcl_snapshot src/database/halo/views/gom_keyword_overview.sql:null:a8d6be4824b548f5eea4e83aee05fb196bc35bf3:create

create or replace force editionable view halo.gom_keyword_overview (
    "Keyword",
    "Context",
    "Description",
    "Dynamically calculated?",
    "Used for duplicate search?",
    "Used for routing?",
    "Only calculate on specific task?",
    "Only run in specific module?"
) as
    select
        lv_charval1              as "Keyword",
        lv_charval3              as "Context",
        lv_requirement           as "Description",
        case
            when instr(lv_charval2, 'select') > 0 then
                'Yes'
            else
                'No'
        end                      as "Dynamically calculated?",
        case
            when lv_numval2 != 0
                 and lv_charval1 != 'TAG' then
                'Yes (Weight: '
                || lv_numval2
                || ')'
            else
                'No'
        end                      as "Used for duplicate search?",
        nvl(routing.rules, 'No') as "Used for routing?",
        (
            select
                wf_task_name
                || ' ('
                || wf_name
                || ')'
            from
                     gom_wf_tasks
                join gom_wf on gom_wf.wf_id = gom_wf_tasks.wf_id
            where
                wf_task_id = lv_charval5
        )                        as "Only calculate on specific task?",
        nvl((
            select
                process
            from
                view_processes
            where
                process_id = lv_limit_to_process
        ), 'No (all)')           as "Only run in specific module?"
    from
        gom_lv
        left join (
            select
                keyword,
                listagg(from_task
                        || ' -> '
                        || to_task, ' | ') as rules
            from
                (
                    select
                        t.wf_task_name
                        || ' ('
                        || tw.wf_name
                        || ')'             from_task,
                        lv_charval1        as keyword,
                        (
                            select
                                wf_task_name
                                || ' ('
                                || wf_name
                                || ')' to_task
                            from
                                     gom_wf
                                join gom_wf_tasks on gom_wf_tasks.wf_id = gom_wf.wf_id
                                                     and gom_wf_tasks.wf_task_id = gom_lv.lv_numval3
                        )                  to_task,
                        gom_lv.lv_charval3 as exec_order
                    from
                             gom_wf tw
                        join gom_wf_tasks t on t.wf_id = tw.wf_id
                        join gom_lv on lv_refid = 400
                                       and lv_numval2 = t.wf_task_id
                    order by
                        wf_task_sortorder asc,
                        lv_charval3 asc
                )
            group by
                keyword
        ) routing on routing.keyword = gom_lv.lv_charval1
    where
            lv_refid = 104
        and lv_numval3 = 2
    order by
        1 asc;

