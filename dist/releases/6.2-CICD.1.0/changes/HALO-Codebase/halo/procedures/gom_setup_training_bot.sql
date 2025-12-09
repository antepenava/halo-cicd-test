-- liquibase formatted sql
-- changeset HALO:1764324957990 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_setup_training_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_setup_training_bot.sql:null:edd0056340759c831c43a81db233614945706d14:create

create or replace procedure halo.gom_setup_training_bot (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation creates individual training records for users based on the configured roles/users in the Training setup record 
-- Input/Output:       p_wf_task_instance_id: ID of the current task instance (automation step) of a Training setup record 
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2019-08-06 
-- Changes:            2.0, Updated due to HALO 3.0, PSP, Minor update to use function to get Master ID instead of select query
--                     3.0, Updated to set the due-date of the training records to the due-date of the parent configuration record (JIRA HAL-19)
--                     4.0, Updated workflow to be configurable via switch. Defaults to 622 for backwards compatibility (https://insife.atlassian.net/browse/HLP-4088) 
------------------------------------------------  
    v_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    v_users_string            gom_training.training_users%type;
    v_users                   apex_t_varchar2;
    v_existing_record_state   number;
    v_training_record         number;
    v_new_master_id           number;
    v_new_task_id             number;
    v_master_title            gom_process_master.master_title%type;
    v_new_revision            number;
    v_due_date                date;
    v_roleimplementationwf_id number := nvl(
        gom_get_common_profile_value('Setup training automator', 'Workflow ID'),
        622
    );
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    begin
        select
            training_users
        into v_users_string
        from
            gom_training
        where
                training_id = v_master_id
            and current_revision = 1;

    exception
        when no_data_found then
            null;
    end;

    v_users := apex_string.split(v_users_string, ':');
    if v_users.count > 0 then 
 
    -- loop through users and create child records linked to the training setup (as children) 
        for u in 1..v_users.count loop 
       -- check if user training record already exist - if not, create new records (training record is assigned to user and a child of the training setup record). 
            begin
                v_training_record := null; -- reset local variable 

                select
                    master_id,
                    master_workflow_complete
                into
                    v_training_record,
                    v_existing_record_state
                from
                    gom_process_master
                where
                        master_wf_id = v_roleimplementationwf_id
                    and master_user_id = v_users(u)
                    and current_revision = 1
                    and master_parent_id = v_master_id;

            exception
                when no_data_found then
                    null; -- no existing record 
            end;

            if v_training_record is null then -- Create new record 

                select
                    master_title
                    || ' - '
                    || v_users(u),
                    master_duedate
                into
                    v_master_title,
                    v_due_date
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = v_master_id;

                gom_newprocessrecord(
                    p_master_orgentity_id => null,
                    p_master_title        => v_master_title,
                    p_master_wf_id        => v_roleimplementationwf_id,
                    p_master_parent_id    => v_master_id,
                    p_master_user_id      => v_users(u),
                    p_master_id           => v_training_record,
                    p_master_duedate      => v_due_date
                ); 
 
            -- Start workfow 
                sdb_wf_new_task_instance(
                    workflow_id       => v_roleimplementationwf_id,
                    task_id           => gom_get_first_wf_task_id(v_roleimplementationwf_id),
                    processrecord_id  => v_training_record,
                    prec_revision     => 1,
                    notes             => '',
                    origin_id         => null,
                    v_instance_id_out => v_new_task_id
                );

            elsif v_existing_record_state = 1 then -- Restart existing record with completed workflow 
                begin
                    gom_restart_workflow(
                        p_master_wf_id => v_roleimplementationwf_id,
                        p_master_id    => v_training_record,
                        p_territory_id => null,
                        p_new_revision => v_new_revision
                    );

                end;
            else -- Do nothing - record already exist and is in active workflow 
                null;
            end if;

        end loop;
    end if;  
 
  -- Complete wf step and move to next step in workflow 
    gom_complete_wf_step_bot(p_wf_task_instance_id); 
 
  -- Audit call 
  -- GOM_PROCESS_MASTER_AUD_PROC(); 
exception
    when others then
        gom_write_log('ERROR: GOM_SETUP_TRAINING_BOT failed to run for record '
                      || v_master_id
                      || '. ' || sqlerrm);
end;
/

