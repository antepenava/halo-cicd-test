-- liquibase formatted sql
-- changeset HALO:1764329020907 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_process_task_history.sql
-- sqlcl_snapshot src/database/halo/views/gom_process_task_history.sql:null:4ef527b10709ce77cbef85aa30f351760ca64b8b:create

create or replace force editionable view halo.gom_process_task_history (
    master_id,
    master_notes,
    revision,
    master_title,
    workflow,
    record_created,
    "TASK CREATED",
    task_completed,
    late,
    routed_back,
    task,
    "USER",
    wf_task_type,
    sort_order
) as
    select
        gm.master_id                                                   as master_id,
        gm.master_notes                                                master_notes,
        gm.revision                                                    revision,
        gm.master_title                                                as master_title,
        gom_wf.wf_name                                                 as workflow,
        to_char(gm.master_createtime, 'DD-MON-YYYY HH24:MI')           as record_created,
        to_char(gi.wf_task_instance_createtime, 'DD-MON-YYYY HH24:MI') as "TASK CREATED",
        to_char(wf_task_instance_completedtime, 'DD-MON-YYYY HH24:MI') as task_completed,
        decode(gi.wf_task_instance_completedlate, 1, 'Yes', 'No')      as late,
        decode(gi.wf_task_instance_routedback, 1, 'Yes', 'No')         as routed_back,
        gt.wf_task_name                                                as task,
        gi.wf_task_instance_login_user_id                              as "USER",
        gt.wf_task_type,
        gt.wf_task_sortorder
    from
             gom_process_master gm
        join gom_wf on gom_wf.wf_id = gm.master_wf_id
        join gom_wf_task_instance gi
        join gom_wf_tasks gt on gi.wf_task_instance_taskid = gt.wf_task_id on gi.wf_task_processrecordid = gm.master_id
                                                                              and gi.process_record_revision = gm.revision;

