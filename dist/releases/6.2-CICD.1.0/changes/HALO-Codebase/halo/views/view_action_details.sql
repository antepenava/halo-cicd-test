-- liquibase formatted sql
-- changeset HALO:1764329022673 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_action_details.sql
-- sqlcl_snapshot src/database/halo/views/view_action_details.sql:null:fa12940c5d864d712dbf7b5c6e235b20abd3a56f:create

create or replace force editionable view halo.view_action_details (
    es_id,
    wf_task_name,
    wf_name,
    master_title,
    wf_task_processrecordid,
    process_record_revision,
    task_id,
    wf_task_instance_id
) as
    select
        es.es_id,
        gom_wf_tasks.wf_task_name,
        gom_wf.wf_name,
        gm.master_title,
        gi.wf_task_processrecordid,
        gi.process_record_revision,
        gi.wf_task_instance_taskid task_id,
        gi.wf_task_instance_id
    from
             gom_es es
        join gom_wf_task_instance gi
        join gom_process_master gm on gm.master_id = gi.wf_task_processrecordid
                                      and gm.revision = gi.process_record_revision
        join gom_wf on gom_wf.wf_id = gi.wf_id
        join gom_wf_tasks on gom_wf_tasks.wf_task_id = gi.wf_task_instance_taskid on gi.wf_task_instance_id = es.wf_task_instance_id;

