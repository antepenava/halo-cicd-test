-- liquibase formatted sql
-- changeset HALODB:1764329676371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_wf_tasks_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_wf_tasks_temp_audit.sql:null:ed3c85e15b6e79df6242b05f3cbdb6a2c0f81272:create

create table halodb.gom_wf_tasks_temp_audit (
    wf_task_id                     number not null enable,
    wf_id                          number,
    wf_task_name                   varchar2(255 char),
    wf_task_description            varchar2(1000 char),
    wf_task_assignment_1           number,
    wf_task_assignment_2           number,
    wf_task_escalation             number,
    wf_task_allow_attachments      binary_float,
    wf_task_allow_sendback         binary_float,
    wf_task_allow_routetocomplete  binary_float,
    wf_task_daysallocated          number,
    wf_task_escalatedays           number,
    wf_task_createtime             timestamp(6) with time zone,
    wf_task_lastchanged            timestamp(6) with time zone,
    wf_task_type                   number,
    wf_task_sortorder              number,
    wf_task_bot_function           number,
    wf_task_lock_proc_rec          number,
    wf_task_allowdateoverride      number,
    wf_task_childform              number,
    wf_task_kpi_high               number,
    wf_task_kpi_low                number,
    audit_seq                      number,
    old_new                        varchar2(3 char),
    audit_user                     varchar2(255 char),
    audit_timestamp                timestamp(6),
    wf_task_escalation_workflow    number,
    wf_task_hide_on_individ_assign number,
    wf_task_completion_notif       varchar2(4000 char),
    wf_task_notifydays             number,
    wf_notify_create_user          number,
    wf_task_creation_notification  number,
    wf_task_disabled               number(1, 0),
    wf_task_show_notes             number(20, 0),
    wf_task_incl_late_invest       number(1, 0),
    wf_execute_field_validations   number(1, 0),
    wf_task_condition              number,
    wf_task_autoassign             number,
    wf_task_assign_override        number,
    wf_task_assign_userid          number,
    wf_task_assign_userlevel       number,
    wf_task_bot_function_add       number,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_wf_tasks_temp_audit_id     number default ( halo.seq_gom_wf_tasks_temp_audit_pk.nextval ) not null enable
)
    parallel;

