-- liquibase formatted sql
-- changeset HALO:1764246098170 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_risk_tree_wf_status.sql
-- sqlcl_snapshot src/database/halo/functions/gom_risk_tree_wf_status.sql:null:716f12855b9fa302168df6ed51197d223432704f:create

create or replace function halo.gom_risk_tree_wf_status (
    wf_task_instance_taskid in number,
    process_rec_id          in number,
    process_rec_revision    in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Not used currently 
-- Input/Output:        
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    current_deadline timestamp;
    status           varchar2(255);
    current_step     varchar2(255);
    last_workflow    varchar2(500);
begin
    current_deadline := gom_wf_final_deadline(wf_task_instance_taskid, process_rec_id, process_rec_revision);
    begin
        select
            wf_task_name
        into current_step
        from
            gom_wf_tasks
        where
            wf_task_id = wf_task_instance_taskid;

    exception
        when no_data_found then
            current_step := 'Current workflow step no found.';
    end;

    begin
        select
            wf_name
        into last_workflow
        from
            gom_wf
        where
            wf_id in (
                select
                    wf_id
                from
                    (
                        select
                            wf_id
                        from
                            gom_wf_task_instance
                        where
                                wf_task_processrecordid = process_rec_id
                            and wf_task_instance_completed = 1
                        order by
                            wf_task_instance_completedtime desc
                    )
                where
                    rownum = 1
            );

    exception
        when no_data_found then
            last_workflow := null;
    end;

    if current_deadline is null then
        if last_workflow is not null then
            status := ' (Workflow complete > '
                      || last_workflow
                      || ')';
        else
            status := ' (Not in workflow)';
        end if;
    elsif to_char(current_deadline, 'yyyymmdd') - to_char(current_date, 'yyyymmdd') > 0 then
        status := ' (Workflow deadline: '
                  || to_char(current_deadline, 'dd-MON-yyyy')
                  || ' > '
                  || current_step
                  || ')';
    else
        status := ' (Workflow deadline overdue: '
                  || to_char(current_deadline, 'dd-MON-yyyy')
                  || ' > '
                  || current_step
                  || ')';
    end if;

    return status;
end;
/

