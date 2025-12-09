-- liquibase formatted sql
-- changeset HALO:1764324934811 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_halobot_job.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_halobot_job.sql:null:d97a22b9d703e29a83f432ef242d035e696b8795:create

create or replace procedure halo.gom_halobot_job is  
------------------------------------------------ 
-- Purpose:           Executes automation tasks (robot functions) following these steps: 
--                    1. Identify non-completed (=active) task steps with a configured automation 
--                    2. Check if another GOM_HALOBOT_JOB process is running - if not then: 
--                    3. Loop through all automation steps and execute the configured procedure 
--                    4. Mark end of process (allow next job instance to run) 
-- Input/Output:      v_wf_id: Workflow ID 
--                    v_wf_task_id: Id of the first workflow task 
-- Version:            2.0 
-- Changes:            1.0, 2018-12-13, Created (PSP) 
--                     2.0, 2019-06-23, Security context call updated to use System configuration (PSP) 
--                     3.0, 2020-08-10, Added filter to ensure that deactivated records are not processed (HALO 2.2.6) 
--                     4.0, 2020-09-03, Add filter on WF_FLAG_TASK_STEP  (do not run if step is flagged for manual intervention - WF_FLAG_TASK_STEP ) 
--                     5.0, 2022-04-01, Updated name of auto-scheduler procedure
--                     6.0, 2022-09-08, psp, removed the autoscheduler and moved in separate, parallel job. JIRA-HLP-2250
--                     7.0, 2022-10-25, psp, updated to run additional task automation (if configured) 
--                     8.0, 2024-02-26, vk, removed the deprecated filters for parallel job
--					   9.0, 2024-05-22, GK, added the new join condition on revisions inside the pending_tasks cursor between the gom_wf_task_instance and gom_process_master tables (HLP-8835) 
--                     10.0 2024-07-16  DH remove the check for job running HLP-7318
--                     11.0 2024-08-02  DH HLP-9709, don't process a record which user has open to prevent deadlock
------------------------------------------------  
    job_id      number;
    job_running number;
    run_result  boolean;
    sql_string  varchar2(100);  
  
  -- Identify tasks that are awaiting automatic processing  
    cursor pending_tasks is
    select
        wi.wf_task_instance_id instance_id,
        gl.lv_charval1         bot_function,
        gl_add.lv_charval1     bot_function_additional
    from
             gom_wf_task_instance wi
        join gom_process_master gm on gm.master_id = wi.wf_task_processrecordid
                                      and gm.revision = wi.process_record_revision
                                      and gm.current_revision = 1
                                      and nvl(master_deactivated, 0) = 0
        join gom_wf_tasks wt
        join gom_lv             gl on gl.lv_refid = 22
                          and gl.lv_numval1 = wt.wf_task_bot_function  -- Main task
        left join gom_lv             gl_add on gl_add.lv_refid = 22
                                   and gl_add.lv_numval1 = wt.wf_task_bot_function_add  -- Additional task (runs first - must not include completion of the step)     
                                    on wt.wf_task_id = wf_task_instance_taskid
    where
        wt.wf_task_bot_function is not null
        and nvl(wi.wf_task_instance_completed, 0) <> 1
        and nvl(wf_flag_task_step, 0) = 0
        and gm.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        and not exists (
            select
                1
            from
                gom_process_master_user_locks ul
            where
                    ul.master_id = gm.master_id
                and ul.revision = gm.revision
        )  -- HLP-9709, don't process a record wihch user has open to prevent deadlock
        ;

begin
    gom_set_session_tz();
    
    -- Set security context ', 
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    job_id := halo_bot_log_seq.nextval;
    insert into halo_bot_log (
        id,
        start_time,
        end_time,
        error_desc,
        parallel_job
    ) values ( job_id,
               current_timestamp,
               null,
               null,
               0 );

    commit;
                   
      -- PERFORM JOB LOGIC  
    for wf_instance in pending_tasks loop  
          
            -- Additional automation
        if wf_instance.bot_function_additional is not null then
            sql_string := 'begin '
                          || wf_instance.bot_function_additional
                          || '('
                          || wf_instance.instance_id
                          || '); end;';

            begin
                execute immediate sql_string;
            exception
                when others then
                    gom_write_log('ERROR: GOM_HALBOT_JOB (running extra automation task): '
                                  || substr(sqlerrm, 1, 2000)
                                  || '. SQL statement: ' || sql_string);
            end;

        end if;
            -- Main automation
        sql_string := 'begin '
                      || wf_instance.bot_function
                      || '('
                      || wf_instance.instance_id
                      || '); end;';

        begin
            execute immediate sql_string;
        exception
            when others then
                gom_write_log('ERROR: GOM_HALBOT_JOB: '
                              || substr(sqlerrm, 1, 2000)
                              || '. SQL statement: ' || sql_string);
        end;

        commit;
    end loop;  
      -- END JOB LOGIC SECTION  
      -- Mark end of job  
    update halo_bot_log
    set
        end_time = current_timestamp,
        error_desc = 'INFO: GOM_HALOBOT_JOB finalized without errors'
    where
        id = job_id;

    commit;
exception
    when others then
        gom_write_log('ERROR: GOM_HALBOT_JOB: '
                      || substr(sqlerrm, 1, 2000)
                      || '. SQL statement: ' || sql_string);

        update halo_bot_log
        set
            end_time = current_timestamp,
            error_desc = 'ERROR: GOM_HALOBOT_JOB - please see HALO Application Log for details.'
        where
            id = job_id;

end;
/

