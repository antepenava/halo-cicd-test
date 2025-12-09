-- liquibase formatted sql
-- changeset HALO:1764246098751 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_schedule_create_task.sql
-- sqlcl_snapshot src/database/halo/functions/gom_schedule_create_task.sql:null:311890b2a96f35ba648b808715fa589a1232351c:create

create or replace function halo.gom_schedule_create_task (
    p_instance_date         in date,
    p_instance_wf_id        in number,
    p_instance_task_inst_id in number,
    p_instance_actual_date  in timestamp,
    p_schedule_id           in number,
    p_instance_process_id   in number,
    p_instance_territory    in number,
    p_orgentity_id          in number,
    p_product_id            in number,
    p_study_id              in number,
    p_parent_id             in number,
    p_process_record_id     in number,
    p_instance_wf_task_id   in number default null
) return number is 
------------------------------------------------ 
-- Purpose:            Creates a task instance schedule (a record that will turn into a task intance once the instance date is reached) 
--                     The function is called by the function GOM_SCHEDULE_EXECUTE    
--                     Created records are processed into actual task instances by the Procedure GOM_SCHEDULE_START_WORKFLOWS. 
--                     This function is also used to auto-generate workflows / tasks from other processes (e.g. automatic escaltion of workflow tasks) 
-- Input/Output:       p_SCHEDULE_ID: Link to the Schedule configuration responsible for the schedule 
--                     p_INSTANCE_xx parameters: Various attributes of the task to be created 
-- Version:            1.0, 2018-02-03 Created (PSP) 
--                     2.0, 2019.09.21 Added parent_id, p_process_record_id (PSP) 
--                     3.0, 2022-07-27 PSP: added p_instance_wf_task_id https://insife.atlassian.net/browse/HLP-693
--                     4.0, 2023-01-22 PSP: Updated to populate record content start- and stop dates (https://insife.atlassian.net/browse/HLP-3563) 
--                     5.0, 2024-01-30 PSP: HLP-6713 Updated content start- and stop date logic to support delayed start
------------------------------------------------  
    errors                     varchar2(2000);
    l_record_update_delay_days number;
    l_record_update_period     number;
begin
    errors := '';
    begin
        select
            nvl(lv_numval2, 0),
            nvl(lv_numval1, 0)
        into
            l_record_update_delay_days,
            l_record_update_period
        from
            gom_schedule
            left join gom_lv on lv_numval1 = record_update_period
                                and lv_refid = 931
        where
                schedule_id = p_schedule_id
            and rownum = 1;

    exception
        when others then
            l_record_update_period := 0;
    end;

    insert into gom_schedule_instances (
        schedule_instance_date,
        schedule_instance_wf_id,
        schedule_instance_task_inst_id,
        schedule_instance_actual_date,
        schedule_id,
        schedule_instance_process_id,
        schedule_instance_territory,
        schedule_instance_product,
        schedule_instance_study,
        schedule_instance_orgentity,
        schedule_parent_id,
        schedule_process_record_fixed,
        schedule_instance_wf_task_id
    ) values ( 
            /* "Delayed start" feature - if content period is > 2 */
        case
            when l_record_update_delay_days > 0 then
                p_instance_date + l_record_update_delay_days
            else
                p_instance_date
        end,
        p_instance_wf_id,
        p_instance_task_inst_id,
        p_instance_actual_date,
        p_schedule_id,
        p_instance_process_id,
        p_instance_territory,
        p_product_id,
        p_study_id,
        p_orgentity_id,
        p_parent_id,
        p_process_record_id,
        p_instance_wf_task_id );

    return errors;
end;
/

