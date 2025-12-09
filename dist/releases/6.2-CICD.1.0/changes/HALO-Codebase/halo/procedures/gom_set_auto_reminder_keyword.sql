-- liquibase formatted sql
-- changeset HALO:1764246522813 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_set_auto_reminder_keyword.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_set_auto_reminder_keyword.sql:null:4471ab4eff09a42fa094cf06911489e6e504faee:create

create or replace procedure halo.gom_set_auto_reminder_keyword (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:           This automation Send automatic remider to non halo user after specified days 
				   if no response has been recived for the sent correspondence
1. Checks the workflow is waiting on specific step 
2. Check if no correspondence is recieved 
3. Moves the workflow to send correspondence step.
4. On errors: Stop, and flag the workflow step. Details are written to the workflow history 
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2023-02-13 Ajay Jain: Created  HLP-2228 Automated reminders to non-HALO users
------------------------------------------------  
*/
    l_master_id                number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_task_id                  number := gom_wf_task_id_from_instance(p_wf_task_instance_id);
    l_sent_timestamp           date;
    l_master_parent_id         number := gom_get_parent_record_id(l_master_id);
    l_master_wf_id             number;
    l_auto_reminder_days       number := gom_get_common_profile_value('AUTO_REMINDER', 'Days');
    l_auto_reminder_text       varchar2(20) := gom_get_common_profile_value('AUTO_REMINDER', 'AutoReminderText');
    l_auto_reminder_tag_value  varchar2(50) := 'Send Reminder';
    l_count_outbound           number;
    l_last_correspondence_time date;
    l_count_reminder           number;
    l_latest_remider_time      date;
    l_response_count           number;
    l_response_timestamp       date;
    l_reminder_num             number;
begin 
    --------------------
    -- 1. Determine if an auto-remider need to be sent
    --------------------
    select
        count(*),
        max(create_time)
    into
        l_count_outbound,
        l_last_correspondence_time
    from
        gom_process_master_x_keywords
    where
            master_id = l_master_id
        and keyword = 'Outbound';

    select
        master_wf_id
    into l_master_wf_id
    from
        gom_process_master
    where
        master_id = l_master_id;

    if l_count_outbound > 0 then
        begin
            select
                score,
                modified_time
            into
                l_count_reminder,
                l_latest_remider_time
            from
                gom_process_master_x_keywords
            where
                    master_id = l_master_id
                and keyword = l_auto_reminder_tag_value;

        exception
            when no_data_found then
                l_count_reminder := 0;
                l_latest_remider_time := null;
        end;

        if l_count_reminder = 2 then
			-- Remove Send Reminder keyowrd to stop further reminders
            delete from gom_process_master_x_keywords
            where
                    master_id = l_master_id
                and keyword = l_auto_reminder_tag_value;
			-- Update the workflow history
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'Maximum remider sent to user',
                p_pending_jobs => 0
            );

            gom_complete_wf_step(p_wf_task_instance_id, current_date);
            return;
        elsif
            l_count_reminder = 1
            and trunc(sysdate - l_latest_remider_time) > l_auto_reminder_days
        then
            select
                count(*),
                max(gm.master_createtime)
            into
                l_response_count,
                l_response_timestamp
            from
                gom_process_master            gm,
                gom_process_master_x_keywords gk
            where
                    gm.master_parent_id = l_master_parent_id
                and gm.current_revision = 1
                and gm.master_id = gk.master_id
                and gm.master_wf_id = l_master_wf_id
                and gk.keyword = 'Inbound';

            if
                l_response_count > 0
                and l_response_timestamp > l_last_correspondence_time
            then
				-- Update the workflow history
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Response has been recived from user',
                    p_pending_jobs => 0
                ); 
				-- Complete workflow step
                gom_complete_wf_step(p_wf_task_instance_id, current_date);
                return;
            elsif
                l_response_count > 0
                and l_response_timestamp < l_last_correspondence_time
                and trunc(sysdate - l_last_correspondence_time) <= l_auto_reminder_days
            then
                return;
            elsif
                l_response_count = 0
                and trunc(sysdate - l_last_correspondence_time) <= l_auto_reminder_days
            then
                return;
            else 
				--Update the subject in master_title column to auto reminder and count of remineder first or second 
                l_reminder_num := l_count_reminder + 1;
                update gom_process_master
                set
                    master_title = l_auto_reminder_text
                                   || ' '
                                   || l_reminder_num
                                   || ': '
                                   || master_title
                where
                        master_id = l_master_id
                    and current_revision = 1;
				--Update Send Reminder keyword	to set the number of reminder sent 			
                update gom_process_master_x_keywords
                set
                    modified_time = current_timestamp,
                    score = l_reminder_num
                where
                        master_id = l_master_id
                    and keyword = l_auto_reminder_tag_value;
				--Update gom notification to resend the previous correspondence
                update gom_notifications
                set
                    sent_timestamp = null
                where
                    master_id = l_master_id;
				-- Update the workflow history
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Reminder '
                               || l_reminder_num
                               || ' set to be sent ',
                    p_pending_jobs => 0
                );

                gom_complete_wf_step(p_wf_task_instance_id, current_date);
            end if;

        elsif l_count_reminder = 0 then
            select
                count(*),
                max(gm.master_createtime)
            into
                l_response_count,
                l_response_timestamp
            from
                gom_process_master            gm,
                gom_process_master_x_keywords gk
            where
                    gm.master_parent_id = l_master_parent_id
                and gm.current_revision = 1
                and gm.master_id = gk.master_id
                and gm.master_wf_id = l_master_wf_id
                and gk.keyword = 'Inbound';

            if
                l_response_count > 0
                and l_response_timestamp > l_last_correspondence_time
            then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Response has been recived from user',
                    p_pending_jobs => 0
                );

                gom_complete_wf_step(p_wf_task_instance_id, current_date);
                return;
            elsif
                l_response_count > 0
                and l_response_timestamp < l_last_correspondence_time
                and trunc(sysdate - l_last_correspondence_time) <= l_auto_reminder_days
            then
                return;
            elsif
                l_response_count = 0
                and trunc(sysdate - l_last_correspondence_time) <= l_auto_reminder_days
            then
                return;
            else 
				--Update the subject in master_title column to auto reminder and count of remineder first or second 
                l_reminder_num := l_count_reminder + 1;
                update gom_process_master
                set
                    master_title = l_auto_reminder_text
                                   || ' '
                                   || l_reminder_num
                                   || ': '
                                   || master_title
                where
                        master_id = l_master_id
                    and current_revision = 1;
				--Update gom notification to resend the previous correspondence
                update gom_notifications
                set
                    sent_timestamp = null
                where
                    master_id = l_master_id;
				--SET Send Reminder keyword	
                gom_add_keywords(
                    p_master_id => l_master_id,
                    p_keyword   => l_auto_reminder_tag_value,
                    p_context   => 'TAG',
                    p_score     => 1,
                    p_update    => 1
                ); 
				-- Update the workflow history
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Reminder '
                               || l_reminder_num
                               || ' set to be sent ',
                    p_pending_jobs => 0
                );

                gom_complete_wf_step(p_wf_task_instance_id, current_date);
            end if;

        end if;

    end if;

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Setting auto remider keyword failed for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_set_auto_reminder_keyword;
/

