-- liquibase formatted sql
-- changeset HALO:1764324986642 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_transfer_regreq.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_transfer_regreq.sql:null:5494ed811da3155262acd83237ef95bc5b16b415:create

create or replace procedure halo.sdb_transfer_regreq (
    p_wf_task_instance_id in number
) is 
  ------------------------------------------------ 
  -- Purpose:            This procedure transfers the status of regulatory reporting rules from the SDB integration.  
  -- Input/Output:       p_wf_task_instance: Current step of the process record with the rule in HALO.  
  --                     The task of the instance should be configured as a robot step calling this procedure to check and update the status automatically. 
  -- Version:            2.0 
  -- Changes:            1.0, 2018-12-13, Created (PSP) 
  --                     2.0, 2019-06-23, Security context call updated to use System configuration (PSP) 
  --                     3.0 2020-03-29 psp: task origin removed (obsolete in HALO 2.2) 
  --                     4.0, 2022-09-11 psp: Updated with error handling (https://insife.atlassian.net/browse/HLP-2241) 
  ------------------------------------------------  
    v_count            number;
    v_new_instance_id  number;
    v_errormsg         varchar2(4000);
    v_argus_reg_rep_id varchar2(500);
begin 
      -- Set security context 
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace'))); 
    -----------------------
    -- Check if req. is added in queue
    -----------------------
    select
        count(*)
    into v_count
    from
        sdb_x_gom_regreq
    where
        regreq_id = p_wf_task_instance_id; 
    
    -----------------------
    -- Add to queue
    -----------------------
    if v_count = 0 then 
        -- add record in x table to initiate transfer to Argus (handled by Argus database job) 
        insert into sdb_x_gom_regreq (
            regreq_id,
            updated,
            processed
        ) values ( p_wf_task_instance_id,
                   current_date,
                   null );

        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'Waiting for Safety database to pickup the new rule..',
            p_pending_jobs => 0
        );

    end if;   
    -----------------------------
    -- Wait for reply from Argus: If task Argus information is received then task is complete and can be closed 
    -----------------------------
    begin
        select
            errormsg,
            argus_reg_rep_id
        into
            v_errormsg,
            v_argus_reg_rep_id
        from
            sdb_x_gom_regreq
        where
                regreq_id = p_wf_task_instance_id
            and ( argus_reg_rep_id is not null
                  or errormsg is not null ) -- We got a response - or an error
            and rownum = 1; -- There should only be one response for a specific rule (we never add if the rule is already pending Argus)
        if v_argus_reg_rep_id is not null then
            -- Complete current task 
            update gom_process_master
            set
                source_system_ref = v_argus_reg_rep_id
            where
                    master_id = gom_get_instance_master_id(p_wf_task_instance_id)
                and current_revision = 1;

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => null,
                p_notes        => 'Safety database configuration completed',
                p_pending_jobs => 0
            );

            gom_complete_wf_step(p_wf_task_instance_id, current_date);
        else -- Error
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Safety database configuration failed: ' || v_errormsg,
                p_pending_jobs => null
            );
        end if;

    exception
        when no_data_found then
            null; -- We are still waiting for answer
    end;

    gom_write_log('INFO: SDB_TRANSFER_REGREQ: Successfully run on task ID ' || p_wf_task_instance_id);
exception
    when others then
        gom_write_log('ERROR: SDB_TRANSFER_REGREQ: ' || sqlerrm);
end;
/

