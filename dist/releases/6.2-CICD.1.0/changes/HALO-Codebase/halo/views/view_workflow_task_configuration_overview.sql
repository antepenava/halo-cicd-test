-- liquibase formatted sql
-- changeset HALO:1764329078010 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_workflow_task_configuration_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_workflow_task_configuration_overview.sql:null:6e4f65ba36055a85457c702f017315c6b0896c3e:create

create or replace force editionable view halo.view_workflow_task_configuration_overview (
    "KPI HIGH",
    "KPI LOW",
    wf_id,
    "ASSOCIATED CORE PROCESS",
    workflow,
    task,
    action,
    action_list,
    forms,
    description,
    "DAYS ALLOCATED",
    "DUE SOON NOTIFICATION (DAYS)",
    assignee,
    "ESCALATE TO",
    "ESCALATE AFTER",
    type,
    "LOCK RECORD",
    "NOTIFY CREATOR AT COMPLETE",
    "NOTIFY GROUP AT COMPLETE",
    "NOTIFY ASSIGN GROUP ON CREATION",
    wf_task_id,
    wf_coreprocess,
    wf_description,
    usergroup_description,
    not_last_step,
    wf_task_condition,
    task_type,
    automation_procedure_1,
    automation_procedure_2
) as
    select
        to_char(gt.wf_task_kpi_high)                                                                                          as "KPI HIGH"
        ,
        to_char(gt.wf_task_kpi_low)                                                                                           as "KPI LOW"
        ,
        gt.wf_id,
        (
            select
                process
            from
                view_processes
            where
                process_id = gom_wf.wf_coreprocess
        )                                                                                                                     as "ASSOCIATED CORE PROCESS"
        ,
        gom_wf.wf_name                                                                                                        workflow
        ,
        row_number()
        over(partition by gt.wf_id
             order by
                 nvl(gt.wf_task_disabled, 0),
                 gt.wf_task_sortorder
        )
        || ' '
        || wf_task_name                                                                                                       as task
        ,
        (
            select
                listagg(act.lv_charval1,
                        chr(10)) within group(
                order by
                    1 asc
                ) action
            from
                gom_wf_task_actions gta
                left join gom_lv              act on act.lv_refid = 9
                                        and act.lv_numval1 = gta.wf_task_action_id
            where
                    gta.wf_task_id = gt.wf_task_id
                and gta.wf_task_id = gt.wf_task_id
            group by
                gta.wf_task_id
        )                                                                                                                     action,
        (
            select
                listagg(act.lv_charval1, ', ') within group(
                order by
                    1 asc
                ) action
            from
                gom_wf_task_actions gta
                left join gom_lv              act on act.lv_refid = 9
                                        and act.lv_numval1 = gta.wf_task_action_id
            where
                    gta.wf_task_id = gt.wf_task_id
                and gta.wf_task_id = gt.wf_task_id
                and nvl(act.lv_numval2, 0) = 0 /* is form */
            group by
                gta.wf_task_id
        )                                                                                                                     actionlist
        ,
        (
            select
                listagg(act.lv_charval1, ', ') within group(
                order by
                    1 asc
                ) action
            from
                gom_wf_task_actions gta
                left join gom_lv              act on act.lv_refid = 9
                                        and act.lv_numval1 = gta.wf_task_action_id
            where
                    gta.wf_task_id = gt.wf_task_id
                and gta.wf_task_id = gt.wf_task_id
                and nvl(act.lv_numval2, 0) = 1 /* is form */
            group by
                gta.wf_task_id
        )                                                                                                                     forms,
        replace(
            replace(
                replace(
                    replace(
                        replace(
                            replace(
                                nvl(wf_task_description, '-'),
                                '<p>',
                                ''
                            ),
                            '</p>',
                            ''
                        ),
                        '<strong>',
                        ''
                    ),
                    '</strong>',
                    ''
                ),
                '<br />',
                ''
            ),
            '&nbsp;',
            ' '
        )                                                                                                                     description
        ,
        decode(gt.wf_task_daysallocated, null, '', gt.wf_task_daysallocated || ' days')                                       as "DAYS ALLOCATED"
        ,
        decode(gt.wf_task_notifydays, null, '-', gt.wf_task_notifydays || ' days before duedate')                             as "DUE SOON NOTIFICATION (DAYS)"
        ,
        nvl(assignee.usergroup_name, '-')                                                                                     assignee
        ,
        decode(escalate_to.usergroup_name, '', '-', null, '-',
               escalate_to.usergroup_name)                                                                                    as "ESCALATE TO"
               ,
        decode(gt.wf_task_escalatedays,
               null,
               '-',
               to_char(gt.wf_task_escalatedays)
               || ' Days')                                                                                                           as
               "ESCALATE AFTER",
        decode(wf_task_type, 0, 'Manual (handled by group or individual)', 'Automatic ('
                                                                           || gl.lv_charval2
                                                                           || ')')                                                                                                               type
                                                                           ,
        decode(gt.wf_task_lock_proc_rec, 1, 'Yes', '-')                                                                       as "LOCK RECORD"
        ,
        decode(gt.wf_notify_create_user, 1, 'Yes', '-')                                                                       as "NOTIFY CREATOR AT COMPLETE"
        ,
        (
            select
                listagg(usergroup_name, ', ')
            from
                gom_usergroups
            where
                gom_check_multi_val_lov(gt.wf_task_completion_notif, usergroup_id) = 1
        )                                                                                                                     as "NOTIFY GROUP AT COMPLETE"
        ,
        decode(gt.wf_task_creation_notification, 1, 'Yes', '-')                                                               as "NOTIFY ASSIGN GROUP ON CREATION"
        ,
        gt.wf_task_id,
        gom_wf.wf_coreprocess,
        gom_wf.wf_description,
        assignee.usergroup_description,
        (
            select
                case
                    when gt.wf_task_sortorder < max(x.wf_task_sortorder) then
                        1
                    else
                        null
                end is_last
            from
                gom_wf_tasks x
            where
                x.wf_id = gt.wf_id
        )                                                                                                                     not_last_step
        ,
        decode(wf_task_condition, 1, 'Always run', 2, 'Only run on validation errors',
               '-')                                                                                                           wf_task_condition
               ,
        decode(wf_task_type, 0, 'Manual (handled by group or individual)', 'Automation (handled by automation procedure(s))') task_type
        ,
        decode(wf_task_type,
               0,
               null,
               replace(gl.lv_charval1
                       || ' ['
                       || gl.lv_charval2
                       || ']', ' []', ''))                                                                                                   automation_procedure_1
                       ,
        decode(wf_task_type,
               0,
               null,
               replace(gl2.lv_charval1
                       || ' ['
                       || gl2.lv_charval2
                       || ']', ' []', ''))                                                                                                   automation_procedure_2
    from
        gom_wf_tasks   gt
        left join gom_wf on gom_wf.wf_id = gt.wf_id
                            and gom_wf.wf_enabled = 1
        left join gom_lv         gl on gl.lv_refid = 22
                               and gl.lv_numval1 = gt.wf_task_bot_function
        left join gom_usergroups assignee on assignee.usergroup_id = gt.wf_task_assignment_1
        left join gom_usergroups escalate_to on escalate_to.usergroup_id = gt.wf_task_escalation
        left join gom_lv         gl2 on gl2.lv_refid = 22
                                and gl2.lv_numval1 = gt.wf_task_bot_function_add
    where
        nvl(gt.wf_task_disabled, 0) = 0
    order by
        1 asc,
        2 asc,
        3 asc;

