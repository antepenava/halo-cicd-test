-- liquibase formatted sql
-- changeset HALO:1764329075446 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_task_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_task_overview.sql:null:0037f8b7a7cead08a57ee599a1814736149a0070:create

create or replace force editionable view halo.view_task_overview (
    title,
    recordid,
    recordrevision,
    wf_task_name,
    "Re-routed",
    css_style_routed,
    wf_task_instance_completedtime,
    css_style,
    lti_link,
    timely,
    wf_task_instance_id,
    wf_id,
    prefix,
    completed,
    creator,
    assignee,
    territories,
    user_access,
    assignment_date
) as
    select
        gpm.master_title                                       as title,
        gi.wf_task_processrecordid                             as recordid,
        gi.process_record_revision                             as recordrevision,
        tasks.wf_task_name                                     as wf_task_name,
        decode(gi.wf_task_instance_routedback, 1, 'Yes', 'No') as "Re-routed",
        null                                                   as css_style_routed,
        gi.wf_task_instance_completedtime,
        case
            when wf_task_instance_completedif < 0 then
                ''
            when wf_task_instance_completedif = 0 then
                'class="badge bg-warning"'
            when wf_task_instance_completedif > 0 then
                'class="badge bg-danger"'
            else
                null
        end                                                    as css_style,
        case
            when wf_task_instance_completedif > 0 then
                'view late task info'
            else
                null
        end                                                    as lti_link,
        gi.wf_task_instance_completedif                        as timely,
        gi.wf_task_instance_id                                 as wf_task_instance_id,
        gi.wf_id                                               as wf_id,
        wf.wf_recordprefix                                     as prefix,
        gi.wf_task_instance_completed                          as completed,
        (
            select
                wfti2.wf_task_instance_login_user_id
            from
                gom_wf_task_instance wfti2
            where
                wf_task_instance_id in ( (
                    select
                        min(wf_task_instance_id)
                    from
                        gom_wf_task_instance wfti3
                    where
                            wfti3.process_record_revision = gpm.revision
                        and wfti3.wf_task_processrecordid = gpm.master_id
                ) )
        )                                                      as creator,
        gpm.master_user_id                                     as assignee,
        (
            select
                territories
            from
                view_master_territories
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )                                                      as territories,
        decode(
            gom_user_task_instance_access(gi.wf_task_instance_id,
                                          v('APP_USER')),
            1,
            'Read',
            2,
            'Write',
            'No access'
        )                                                      as user_access,
        (
            select
                trunc(ac.update_time)
            from
                gom_audit_chars ac
            where
                ac.gom_audit_chars_id = (
                    select
                        max(ac2.gom_audit_chars_id)
                    from
                        gom_audit_chars ac2
                    where
                            ac2.process_record_id = gpm.master_id
                        and gpm.master_user_id is not null
                        and ac2.field_label = 'Master Record User ID'
                )
        )                                                      as assignment_date
    from
        gom_wf_task_instance gi,
        gom_wf_tasks         tasks,
        gom_wf               wf,
        gom_process_master   gpm
    where
            gpm.current_revision = 1
        and gpm.master_id = gi.wf_task_processrecordid
-- Check data access
        and ( gpm.master_orgentity_id is null
              or gom_user_is_admin() = 1
              or gpm.master_orgentity_id in (
            select
                oxo.oxo_orgentity_linked_id
            from
                gom_orgentity_x_orgentity oxo
            where
                    oxo.oxo_orgentity_id = gom_user_orgentity(v('APP_USER'))
                and gom_current_prec_revision(oxo_orgentity_id) = oxo.oxo_orgentity_revision
        ) )
        and wf.wf_id = gi.wf_id
        and tasks.wf_task_id = gi.wf_task_instance_taskid
    order by
        gi.wf_task_instance_completedtime desc;

