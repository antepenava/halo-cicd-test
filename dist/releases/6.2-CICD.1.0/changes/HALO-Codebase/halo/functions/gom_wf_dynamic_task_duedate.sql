-- liquibase formatted sql
-- changeset HALO:1764246101806 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_dynamic_task_duedate.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_dynamic_task_duedate.sql:null:63577eb58f7e856f64b30ebc9e8a93e8a7842061:create

create or replace function halo.gom_wf_dynamic_task_duedate (
    p_wf_task_id              in number,
    p_wf_process_record_id    in number,
    p_process_record_revision in number
) return number is 
------------------------------------------------ 
-- Purpose:            Get days remaining for a specific task based on dynamic calculation of the task step "portion" of the overall process record due date. The days available for the current task step 
--                     is calculated according to the following formula:  
--                     [Days allocated for current step] / [Days allocated for all remaining task steps] * [days left until process record due date] 
--                     If the switch "Workflow due date configuration" > "Fixed task due date" is set to Yes, and the Process record do not have an overall end date, the following formula is used: 
--                     [Days configured for the current task step]  
-- Input/Output:       p_wf_task_id: ID of the workflow task (used to get the configuration of the workflow task) 
--                     p_wf_process_record_id: ID of the master record for which to calculate the due date 
--                     p_process_record_revision: Revision of the master record 
-- Version:            1.0, 2018-02-03 PSP 
--                     2.0, 2019-11-01 PSP Added switch for Workflow due date configuration > Fixed task due date 
--                     3.0, 2020-01-19 PSP Changed logic for tasks configured without a due date. These will be set to null instead of 1 day.  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     4.0, 2022-03-29 PSP: Updated to ensure that steps are late if overall timeline is late (bug fix, HALO 4.0)
--                     5.0, 2023-06-28 PSP: HLP-5549 Updated the fixed due date scennario to run no matter if due date is populated or not. 
--                     6.0, 2024-01-09 JD: HLP-6222 - Fix to calculate due date based on enabled tasks only
------------------------------------------------ 
    v_deadline                   timestamp;
    v_days_remaining             number;
    v_current_step_allocation    number;
    v_total_remaining_allocation number;
    v_corrected_days_remaining   number;
    v_step_number                number;
    v_record_due                 gom_process_master.master_duedate%type;
begin
    if p_wf_task_id is not null then 
       -- Get record master due date (if set) 
        begin
            select
                master_duedate
            into v_record_due
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = p_wf_process_record_id;

        exception
            when no_data_found then
                v_record_due := null;
        end; 

       -- Get overall workflow deadline 
        v_deadline := gom_wf_final_deadline(p_wf_task_id, p_wf_process_record_id, p_process_record_revision); 
       -- Get days allocated for current workflow step. Adjust here to change system default due days allocated for a task 
        select
            nvl(wf_task_daysallocated, null)
        into v_current_step_allocation
        from
            gom_wf_tasks
        where
            wf_task_id = p_wf_task_id; 
       -- Get number of current task step 
        select
            nvl(wf_task_sortorder, 0)
        into v_step_number
        from
            gom_wf_tasks
        where
            wf_task_id = p_wf_task_id; 
       -- Get days allocated for current + remaining steps 
        select
            sum(nvl(wf_task_daysallocated, 1))
        into v_total_remaining_allocation
        from
            gom_wf_tasks
        where
            wf_id in (
                select
                    wf_id
                from
                    gom_wf_tasks
                where
                    wf_task_id = p_wf_task_id
            )
            and wf_task_sortorder >= v_step_number
            and nvl(wf_task_disabled, 0) = 0;  
       -- Calculate dynamic days remaining 
        if trunc(v_deadline) < trunc(current_timestamp) then
            v_corrected_days_remaining := trunc(v_deadline) - trunc(current_timestamp);
        elsif v_current_step_allocation is null then
            v_corrected_days_remaining := null; -- Nothing is configured 
        elsif v_current_step_allocation = 0 then
            v_corrected_days_remaining := 0; -- 0 days should only be used on robot-steps! 
        elsif gom_get_common_profile_value('Workflow due date configuration', 'Fixed task due date') = 'Yes' then
            v_corrected_days_remaining := v_current_step_allocation;
        elsif trunc(v_deadline) > trunc(current_date) then
            v_corrected_days_remaining := ( v_current_step_allocation / v_total_remaining_allocation ) * ( trunc(v_deadline) - trunc(
            current_date) );
        else
            v_corrected_days_remaining := trunc(v_deadline) - trunc(current_timestamp); -- Default to actual deadline
        end if;

    else
        v_corrected_days_remaining := 0;
    end if;

    return ( v_corrected_days_remaining ); -- Removed CEIL
end;
/

