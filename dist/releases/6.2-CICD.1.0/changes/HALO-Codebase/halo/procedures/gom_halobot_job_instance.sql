-- liquibase formatted sql
-- changeset HALO:1764246491140 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_halobot_job_instance.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_halobot_job_instance.sql:null:e24ebeefb2e52485558129c436867228e8cd2b35:create

create or replace procedure halo.gom_halobot_job_instance (
    p_wf_task_instance_id number
) is  
------------------------------------------------ 
-- Purpose:           Executes automation tasks (robot functions) on a specific workflow instance
-- Input/Output:      p_task_instance_id: Workflow task instance ID 
-- Changes:           1.0, 2021-09-21, PSP, Created, JIRA HAL-95
--                    2.0, 2022-03-13, PSP, Updated with 2nd automation job (introduced to support auto-case summary)
--                    2.1, 2022-04-01, PSP, Updated to make sure the function (bot) is reset between additional and main section.
------------------------------------------------  
    l_run_result   boolean;
    l_sql_string   varchar2(100);
    l_bot_function varchar2(100);
begin  
    -- Additional automation (runs before the main automation)
    begin
        select
            gl.lv_charval1 bot_function
        into l_bot_function
        from
                 gom_wf_task_instance wi
            join gom_wf_tasks wt
            join gom_lv gl on gl.lv_refid = 22
                              and gl.lv_numval1 = wt.wf_task_bot_function_add on wt.wf_task_id = wi.wf_task_instance_taskid
        where
            wt.wf_task_bot_function_add is not null
            and wi.wf_task_instance_createtime is not null
            and nvl(wi.wf_task_instance_completed, 0) <> 1
            and nvl(wi.wf_flag_task_step, 0) = 0
            and nvl(wi.wf_task_instance_job_running, 0) = 0
            and nvl(wf_task_instance_async_job_pending, 0) = 0 -- This ensures that the manual completion of a step does not go into an infinite loop for async. jobs
            and wi.wf_task_instance_id = p_wf_task_instance_id;

    exception
        when no_data_found then
            null;
    end;
    -- PERFORM JOB LOGIC  
    if l_bot_function is not null then
        update gom_wf_task_instance
        set
            wf_task_instance_job_running = 1
        where
            wf_task_instance_id = p_wf_task_instance_id;

        l_sql_string := 'begin '
                        || l_bot_function
                        || '('
                        || p_wf_task_instance_id
                        || '); end;';
        begin
            execute immediate l_sql_string;
        exception
            when others then
                gom_write_log('ERROR: GOM_HALOBOT_JOB_INSTANCE: '
                              || substr(sqlerrm, 1, 2000)
                              || '. SQL statement: ' || l_sql_string);
        end;

        update gom_wf_task_instance
        set
            wf_task_instance_job_running = 0
        where
            wf_task_instance_id = p_wf_task_instance_id;

    end if;  
    -- Main automation
    l_bot_function := null;
    begin
        select
            gl.lv_charval1 bot_function
        into l_bot_function
        from
                 gom_wf_task_instance wi
            join gom_wf_tasks wt
            join gom_lv gl on gl.lv_refid = 22
                              and gl.lv_numval1 = wt.wf_task_bot_function on wt.wf_task_id = wi.wf_task_instance_taskid
        where
            wt.wf_task_bot_function is not null
            and wi.wf_task_instance_createtime is not null
            and nvl(wi.wf_task_instance_completed, 0) <> 1
            and nvl(wi.wf_flag_task_step, 0) = 0
            and nvl(wi.wf_task_instance_job_running, 0) = 0
            and nvl(wf_task_instance_async_job_pending, 0) = 0 -- This ensures that the manual completion of a step does not go into an infinite loop for async. jobs
            and wi.wf_task_instance_id = p_wf_task_instance_id;

    exception
        when no_data_found then
            null;
    end;
    -- PERFORM JOB LOGIC  
    if l_bot_function is not null then
        update gom_wf_task_instance
        set
            wf_task_instance_job_running = 1
        where
            wf_task_instance_id = p_wf_task_instance_id;

        l_sql_string := 'begin '
                        || l_bot_function
                        || '('
                        || p_wf_task_instance_id
                        || '); end;';
        begin
            execute immediate l_sql_string;
        exception
            when others then
                gom_write_log('ERROR: GOM_HALOBOT_JOB_INSTANCE: '
                              || substr(sqlerrm, 1, 2000)
                              || '. SQL statement: ' || l_sql_string);
        end;

        update gom_wf_task_instance
        set
            wf_task_instance_job_running = 0
        where
            wf_task_instance_id = p_wf_task_instance_id;

    end if;

    gom_write_log('INFO: GOM_HALOBOT_JOB_INSTANCE: Completed for '
                  || p_wf_task_instance_id
                  || ' Bot function: ' || l_bot_function);
exception
    when others then
        gom_write_log('ERROR: GOM_HALOBOT_JOB_INSTANCE: '
                      || substr(sqlerrm, 1, 2000)
                      || '. SQL statement: ' || l_sql_string);
end;
/

