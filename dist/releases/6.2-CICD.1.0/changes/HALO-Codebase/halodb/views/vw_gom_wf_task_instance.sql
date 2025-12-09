-- liquibase formatted sql
-- changeset HALODB:1764329909720 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_task_instance.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_task_instance.sql:null:8797616e0224ac1c6dd4471fd09732dd3dc24a1b:create

create or replace force editionable view halodb.vw_gom_wf_task_instance (
    wf_task_instance_id,
    wf_task_instance_taskid,
    wf_task_instance_createtime,
    wf_task_instance_lastchanged,
    wf_task_instance_dueby,
    wf_task_instance_escalateby,
    wf_id,
    wf_task_instance_groupid,
    wf_task_instance_completed,
    wf_task_instance_completedtime,
    wf_task_processrecordid,
    wf_task_instance_completescore,
    wf_task_instance_completedif,
    wf_task_instance_escalateid,
    wf_task_instance_notes,
    wf_task_instance_ltireason,
    wf_task_instance_ltitime,
    wf_task_instance_ltiimpact,
    wf_task_instance_ltifollowup,
    wf_task_instance_completedlate,
    wf_task_instance_routedback,
    wf_task_instance_rbreason,
    wf_task_instance_nullified,
    wf_task_instance_login_user_id,
    wf_task_instance_escalated,
    wf_task_instance_wfcomplete,
    process_record_revision,
    wf_task_instance_due_notif_sent,
    wf_flag_task_step,
    wf_task_instance_job_running,
    wf_task_instance_async_job_pending,
    entity_id
) as
    select
        src.wf_task_instance_id,
        src.wf_task_instance_taskid,
        src.wf_task_instance_createtime,
        src.wf_task_instance_lastchanged,
        src.wf_task_instance_dueby,
        src.wf_task_instance_escalateby,
        src.wf_id,
        src.wf_task_instance_groupid,
        src.wf_task_instance_completed,
        src.wf_task_instance_completedtime,
        src.wf_task_processrecordid,
        src.wf_task_instance_completescore,
        src.wf_task_instance_completedif,
        src.wf_task_instance_escalateid,
        src.wf_task_instance_notes,
        src.wf_task_instance_ltireason,
        src.wf_task_instance_ltitime,
        src.wf_task_instance_ltiimpact,
        src.wf_task_instance_ltifollowup,
        src.wf_task_instance_completedlate,
        src.wf_task_instance_routedback,
        src.wf_task_instance_rbreason,
        src.wf_task_instance_nullified,
        src.wf_task_instance_login_user_id,
        src.wf_task_instance_escalated,
        src.wf_task_instance_wfcomplete,
        src.process_record_revision,
        src.wf_task_instance_due_notif_sent,
        src.wf_flag_task_step,
        src.wf_task_instance_job_running,
        src.wf_task_instance_async_job_pending,
        src.entity_id
    from
        halodb.gom_wf_task_instance src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

