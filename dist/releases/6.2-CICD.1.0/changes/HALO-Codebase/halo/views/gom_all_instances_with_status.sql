-- liquibase formatted sql
-- changeset HALO:1764329009761 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_all_instances_with_status.sql
-- sqlcl_snapshot src/database/halo/views/gom_all_instances_with_status.sql:null:6eac192588a0868907f79a924ecb1f69c92d51c8:create

create or replace force editionable view halo.gom_all_instances_with_status (
    status,
    process_record_id,
    wf_instance_id,
    completed_time,
    process_record_revision,
    wf_task_instance_taskid
) as
    select
        case
            when wf_task_instance_completed = 1
                 and wf_task_instance_completedtime > current_date - 30
                 and wf_task_instance_routedback = 1
                 and nvl(wf_task_instance_nullified, 0) = 0 then
                'Completed after route back'
            when wf_task_instance_completed = 1
                 and wf_task_instance_completedtime > current_date - 30
                 and nvl(wf_task_instance_routedback, 0) = 0
                 and nvl(wf_task_instance_completedlate, 0) = 0
                 and nvl(wf_task_instance_nullified, 0) = 0 then
                'Completed as expected'
            when wf_task_instance_completed = 1
                 and wf_task_instance_completedlate = 1
                 and nvl(wf_task_instance_nullified, 0) = 0 then
                'Completed late'
        end                            status,
        wf_task_processrecordid        process_record_id,
        wf_task_instance_id            wf_instance_id,
        wf_task_instance_completedtime completed_time,
        process_record_revision,
        wf_task_instance_taskid
    from
        gom_wf_task_instance;

