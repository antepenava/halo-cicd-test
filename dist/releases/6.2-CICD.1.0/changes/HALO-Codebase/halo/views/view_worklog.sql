-- liquibase formatted sql
-- changeset HALO:1764329078147 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_worklog.sql
-- sqlcl_snapshot src/database/halo/views/view_worklog.sql:null:78c52da0d6c8d9b111512990b6de05f298be8766:create

create or replace force editionable view halo.view_worklog (
    master_id,
    master_notes,
    revision,
    master_title,
    workflow,
    record_created,
    "TASK CREATED",
    "TASK COMPLETED",
    late,
    routed_back,
    task,
    "USER",
    wf_task_type,
    breach_reason,
    wf_task_instance_ltitime,
    compliance_impact,
    capa_required,
    wf_task_instance_notes,
    es_id,
    wf_task_instance_id
) as
    select
        gm.master_id                                              as master_id,
        gm.master_notes                                           master_notes,
        gm.revision                                               revision,
        gm.master_title                                           as master_title,
        gom_wf.wf_name                                            as workflow,
        gm.master_createtime                                      as record_created,
        gi.wf_task_instance_createtime                            as "TASK CREATED",
        wf_task_instance_completedtime                            as "TASK COMPLETED",
        decode(gi.wf_task_instance_completedlate, 1, 'Yes', 'No') as late,
        decode(gi.wf_task_instance_routedback, 1, 'Yes', 'No')    as routed_back,
        gt.wf_task_name                                           as task,
        gi.wf_task_instance_login_user_id                         as "USER",
        gt.wf_task_type,
        gi.wf_task_instance_ltireason                             breach_reason,
        gi.wf_task_instance_ltitime,
        decode(gi.wf_task_instance_ltiimpact, 1, 'Yes', 0, 'No',
               'N/A')                                             compliance_impact,
        decode(gi.wf_task_instance_ltifollowup, 1, 'Yes', 0, 'No',
               'N/A')                                             capa_required,
        gi.wf_task_instance_notes,
        es.es_id,
        gi.wf_task_instance_id
    from
             gom_process_master gm
        join gom_wf_task_instance gi
        left join gom_es               es on es.wf_task_instance_id = gi.wf_task_instance_id -- Electronic signatures 
        join gom_wf_tasks         gt on gi.wf_task_instance_taskid = gt.wf_task_id
        join gom_wf on gom_wf.wf_id = gi.wf_id on gi.wf_task_processrecordid = gm.master_id
                                                  and gi.process_record_revision = gm.revision
    order by
        wf_task_instance_id desc;

