-- liquibase formatted sql
-- changeset HALO:1764329073530 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_req_intl_operation_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_req_intl_operation_overview.sql:null:01010205375b71042cbb397f8337401ac7cfe251:create

create or replace force editionable view halo.view_req_intl_operation_overview (
    master_id,
    workflow_type,
    type,
    requirement_title,
    territory,
    field,
    new_value,
    prev_value,
    current_task,
    record_version,
    update_time,
    update_user
) as
    select
        gm.master_id,
        wf.wf_name      workflow_type,
        mt.type,
        gm.master_title requirement_title,
        terr.territory,
        field_label     field,
        field_value     new_value,
        audit_value_old prev_value,
        wt.wf_task_name as current_task,
        record_version,
        update_time,
        update_user
    from
             gom_process_master gm
        join gom_wf                         wf on wf.wf_id = gm.master_wf_id
                          and wf.wf_enabled = 1
                          and wf.wf_coreprocess = 6
        join gom_audit_chars                ac on gm.master_id = ac.process_record_id
                                   and instr(ac.field_label, 'Master ') = 0
        left join view_master_types              mt on mt.type_id = gm.master_type
        left join gom_process_master_x_territory gt on gt.gxt_master_id = gm.master_id
                                                       and gt.gxt_revision = gm.revision
        left join view_territories               terr on terr.territory_id = gt.gxt_territory_id
        left join gom_wf_task_instance           instances on instances.wf_task_processrecordid = gm.master_id
                                                    and instances.process_record_revision = gm.revision
                                                    and wf.wf_id = instances.wf_id
                                                    and nvl(instances.wf_task_instance_completed, 0) = 0
        left join gom_wf_tasks                   wt on wt.wf_task_id = instances.wf_task_instance_taskid
                                     and instances.wf_id = wt.wf_id
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;

