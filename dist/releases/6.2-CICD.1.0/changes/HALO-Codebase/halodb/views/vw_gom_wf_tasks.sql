-- liquibase formatted sql
-- changeset HALODB:1764329910072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_tasks.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_tasks.sql:null:d28183313226422e92cacc5537ff2407ba65ab5b:create

create or replace force editionable view halodb.vw_gom_wf_tasks (
    gom_wf_tasks_id,
    wf_task_id,
    wf_id,
    wf_task_name,
    wf_task_description,
    wf_task_assignment_1,
    wf_task_escalation,
    wf_task_allow_attachments,
    wf_task_allow_sendback,
    wf_task_allow_routetocomplete,
    wf_task_daysallocated,
    wf_task_escalatedays,
    wf_task_createtime,
    wf_task_lastchanged,
    wf_task_type,
    wf_task_sortorder,
    wf_task_bot_function,
    wf_task_lock_proc_rec,
    wf_task_allowdateoverride,
    wf_task_kpi_high,
    wf_task_kpi_low,
    wf_task_escalation_workflow,
    wf_task_hide_on_individ_assign,
    wf_task_completion_notif,
    wf_task_notifydays,
    wf_notify_create_user,
    wf_task_creation_notification,
    wf_task_disabled,
    wf_task_show_notes,
    wf_task_incl_late_invest,
    wf_execute_field_validations,
    wf_task_condition,
    wf_task_autoassign,
    wf_task_assign_override,
    wf_task_assign_userid,
    wf_task_assign_userlevel,
    wf_task_bot_function_add,
    block_distribution,
    nullified_date,
    last_modified_date,
    entity_id
) as
    select
        src.gom_wf_tasks_id,
        src.wf_task_id,
        src.wf_id,
        src.wf_task_name,
        src.wf_task_description,
        src.wf_task_assignment_1,
   --SRC.WF_TASK_ASSIGNMENT_2,
        src.wf_task_escalation,
        src.wf_task_allow_attachments,
        src.wf_task_allow_sendback,
        src.wf_task_allow_routetocomplete,
        src.wf_task_daysallocated,
        src.wf_task_escalatedays,
        src.wf_task_createtime,
        src.wf_task_lastchanged,
        src.wf_task_type,
        src.wf_task_sortorder,
        src.wf_task_bot_function,
        src.wf_task_lock_proc_rec,
        src.wf_task_allowdateoverride,
        src.wf_task_kpi_high,
        src.wf_task_kpi_low,
        src.wf_task_escalation_workflow,
        src.wf_task_hide_on_individ_assign,
        src.wf_task_completion_notif,
        src.wf_task_notifydays,
        src.wf_notify_create_user,
        src.wf_task_creation_notification,
        src.wf_task_disabled,
        src.wf_task_show_notes,
        src.wf_task_incl_late_invest,
        src.wf_execute_field_validations,
        src.wf_task_condition,
        src.wf_task_autoassign,
        src.wf_task_assign_override,
        src.wf_task_assign_userid,
        src.wf_task_assign_userlevel,
        src.wf_task_bot_function_add,
        src.block_distribution,
        src.nullified_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_wf_tasks src
    where
            src.entity_id = (
                select
                    max(lk_wf.entity_id)
                from
                    halodb.gom_wf lk_wf
                where
                        lk_wf.wf_id = src.wf_id
                    and lk_wf.entity_id in ( 1, sys_context('halo_ctx', 'HALO_ENTITY_ID') )
                    and lk_wf.nullified_date is null
            )
        and src.nullified_date is null;

