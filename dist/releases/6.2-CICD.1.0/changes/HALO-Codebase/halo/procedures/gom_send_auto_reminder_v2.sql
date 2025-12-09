-- liquibase formatted sql
-- changeset HALO:1764324956658 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_send_auto_reminder_v2.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_send_auto_reminder_v2.sql:null:6b4ec3ccfd78c7114590ce8244c7465bb397287e:create

create or replace procedure halo.gom_send_auto_reminder_v2 (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:          Send auto-remindenders to recipients of correspondence. Configurable according to the following logic:

To send auto-reminders, configure the auto-reminder step after the step that sends the correspondence. The backend framework in HALO sends reminder until the step is completed – the step will auto-complete when either of the following apply:

- Response to the correspondence is received. This is handled by the general correspondence framework.
- The next Reminder Date keyword (AUTO_REMINDER_DATE) is blank
- The AUTO_REMINDER_MAX_REMINDERS keyword = AUTO_REMINDER_COUNT

The AUTO_REMINDER_COUNT keyword is set by the system each time a reminder is triggered. AUTO_REMINDER_DATE must be configured to auto-calculated based on business logic. When a reminder triggers, the following happens:

- AUTO_REMINDER_COUNT is increased with 1.
- All other keywords are recalculated based on standard keyword configurations
- The correspondence record is sent to the step configured in the keyword AUTO_REMINDER_RERUN_TASK_ID. To simply resend the existing correspondence, sent it to the step configured to send correspondence. To re-calculate the content being sent, sent it to the step generating the template(s) and setting the recipient. If AUTO_REMINDER_NEW_FU is set to Yes, then a new Correspondence record is created, and the current is completed.

Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 Created, 2024-05-19 PSP, HLP-8335, Completely revised logic of original reminder automation to support new requirements 
--                 2.0, 2024-06-05 PSP, Corrected error in the task completion procedure call, HLP-9406
------------------------------------------------  
*/

    l_wf_task_instance_id         number := p_wf_task_instance_id;
    l_master_id                   number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision                    number := gom_current_prec_revision(l_master_id);
    l_task_id                     number := gom_wf_task_id_from_instance(p_wf_task_instance_id);
    l_master_parent_id            number := gom_get_parent_record_id(l_master_id);
    l_auto_reminder_days          number := gom_get_common_profile_value('AUTO_REMINDER_TASK_ID', 'Days');
    l_master_wf_id                number;
    l_auto_reminder_date          gom_process_master_x_keywords.keyword%type;
    l_auto_reminder_date_dt       date;
    l_auto_reminder_max_reminders number;
    l_auto_reminder_count         number;
    l_auto_reminder_rerun_task_id number;
    l_auto_reminder_new_fu        gom_process_master_x_keywords.keyword%type;
begin 

    ------------------------
    -- Get keywords / configurations. Note, these are dynamic and may change for 1st, 2nd, 3rd reminder etc. - that is handled in the keywords themselves
    ------------------------
     
    -- Date of next reminder
    begin
        select
            keyword
        into l_auto_reminder_date
        from
            gom_process_master_x_keywords
        where
                master_id = l_master_id
            and context = 'AUTO_REMINDER_DATE';

        if l_auto_reminder_date is not null then
            l_auto_reminder_date_dt := to_date ( l_auto_reminder_date, 'DD-Mon-YYYY' );
        end if;

    exception
        when others then
            l_auto_reminder_date := null;
    end;
    
    -- Max. reminders to send
    begin
        select
            to_number(keyword)
        into l_auto_reminder_max_reminders
        from
            gom_process_master_x_keywords
        where
                master_id = l_master_id
            and context = 'AUTO_REMINDER_MAX_REMINDERS';

    exception
        when others then
            l_auto_reminder_max_reminders := 2; -- We default to two reminders
    end;    
    
    -- Reminders already sent
    begin
        select
            to_number(keyword)
        into l_auto_reminder_count
        from
            gom_process_master_x_keywords
        where
                master_id = l_master_id
            and context = 'AUTO_REMINDER_COUNT';

    exception
        when others then
            l_auto_reminder_count := 0;
    end;
    
    -- Task to run when reminding (this task is responsible for the actions - i.e., template generation)
    begin
        select
            to_number(keyword)
        into l_auto_reminder_rerun_task_id
        from
            gom_process_master_x_keywords
        where
                master_id = l_master_id
            and context = 'AUTO_REMINDER_TASK_ID';

    exception
        when others then
            l_auto_reminder_rerun_task_id := null;
    end;
    
    -- If this keyword is yes, then we spin up a NEW correspondence record rather than re-running the current one
    begin
        select
            to_number(keyword)
        into l_auto_reminder_new_fu
        from
            gom_process_master_x_keywords
        where
                master_id = l_master_id
            and context = 'AUTO_REMINDER_NEW_FU';

    exception
        when others then
            l_auto_reminder_new_fu := 0;
    end;

    --------------------
    -- 1. Determine relevant action (wait, remind, move on)
    --------------------
    
    -- "Move on" scenario ..
    if l_auto_reminder_date_dt is null then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'No reminder date configured - skipping step',
            p_pending_jobs => 0
        );

        gom_complete_wf_step(p_wf_task_instance_id, current_date);
        return;
    elsif l_auto_reminder_max_reminders <= l_auto_reminder_count then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'Max. no. of reminders sent ('
                       || l_auto_reminder_count
                       || ') - skipping step',
            p_pending_jobs => 0
        );

        gom_complete_wf_step(p_wf_task_instance_id, current_date);
        return; 
    
    -- Send reminder..
    elsif l_auto_reminder_date_dt >= trunc(current_date) then -- Reminder date reached

        if l_auto_reminder_rerun_task_id is not null then    

            -- Clear timestamp - we want to allow re-transmission of the mail
            update gom_notifications
            set
                sent_timestamp = null
            where
                    master_id = l_master_id
                and master_revision = l_revision;

            update gom_wf_task_instance
            set
                wf_task_instance_notes = 'Sending reminder'
            where
                wf_task_instance_id = p_wf_task_instance_id;

            gom_complete_wf_step_new_task(
                p_wf_task_instance_id => l_wf_task_instance_id,
                p_wf_next_task_id     => l_auto_reminder_rerun_task_id,
                p_completed_time      => current_timestamp,
                p_new_revision        => 0,
                p_run_automations     => 0
            );

        else
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Reminding - but no task step configured. Manual handling required.',
                p_pending_jobs => 0
            );

            gom_complete_wf_step(p_wf_task_instance_id, current_date);
        end if;
        
        -- Increase reminder count..
        gom_add_keywords(
            p_master_id  => l_master_id,
            p_keyword    => l_auto_reminder_count + 1,
            p_context    => 'AUTO_REMINDER_COUNT',
            p_confidence => 1,
            p_update     => 1
        ); 
        
        -- Nothing more to do - pushed out of reminder step and waiting for getting pushed back into the step by other workflow tasks.
    else -- Just wait for time to the next reminder 
        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'Next reminder ('
                                     || l_auto_reminder_count
                                     || '/'
                                     || l_auto_reminder_max_reminders
                                     || ') on '
                                     || l_auto_reminder_date
                                     || '--'
                                     || trunc(current_timestamp)
        where
            wf_task_instance_id = p_wf_task_instance_id;

    end if;

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Setting auto reminder keyword failed for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_send_auto_reminder_v2;
/

