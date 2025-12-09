-- liquibase formatted sql
-- changeset HALO:1764246525564 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_icsr_to_source.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_icsr_to_source.sql:null:5ee9314e9914a904eddcdd3e4358f513e01238d0:create

create or replace procedure halo.gom_submit_icsr_to_source (
    p_instance_id number
) is
------------------------------------------------ 
-- Purpose:            Submits the updated ICSR to source
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2023-06-14 AJ Created HLP-4569 Send ICSR to source with update  
--                     1.1, 2025-08-18 DH CUST-1935 - added exception block for selecting l_init_master_dest_name and l_master_dest_name to stop the automator and display the instance message why it failed

------------------------------------------------  

    l_master_id                number := gom_get_instance_master_id(p_instance_id);
    l_revision                 number := gom_current_prec_revision(l_master_id);
    l_workflow_id              varchar2(500) := gom_get_common_profile_value('GOM_SUBMIT_ICSR_TO_SOURCE', 'Workflow_id');
    l_type_id                  number;
    l_org_dest_id              number;
    l_submission_id            number;
    l_master_orgentity_id      number;
    l_master_title             varchar2(2000);
    l_init_master_orgentity_id number;
    l_dest_name                varchar2(1000) := gom_get_common_profile_value('GOM_SUBMIT_ICSR_TO_SOURCE', 'DEST_NAME');
    l_master_dest_name         varchar2(1000);
    l_init_master_dest_name    varchar2(1000);
begin 
	--Only send submission if it is a folloup record
    if l_revision > 1 then
        select
            type_id
        into l_type_id
        from
            view_master_types
        where
                type = 'E2B XML (R3)'
            and wf_id = l_workflow_id;

		--Fetch the initial record destination id
        select
            master_orgentity_dest_id
        into l_init_master_orgentity_id
        from
            gom_process_master
        where
                master_id = l_master_id
            and revision = 1;

        if l_init_master_orgentity_id is not null then
            begin --CUST-1935

		    --Fetch the initial record destination name
                select
                    master_title
                into l_init_master_dest_name
                from
                    gom_process_master
                where
                        master_id = l_init_master_orgentity_id
                    and current_revision = 1;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Auto-scheduled. Updated ICSR Report submission not required as destination is incorrect',
                        p_pending_jobs => null
                    );

                    return;
            end;
        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Auto-scheduled. Updated ICSR Report submission not required as initial destination is not set',
                p_pending_jobs => null
            );

            gom_complete_wf_step_bot(p_instance_id);
            return;
        end if;

		--Check if initial destination as set in configuration l_dest_name
        if l_init_master_dest_name = l_dest_name then
			--Fetch the destination for current revision
            select
                master_orgentity_dest_id,
                master_orgentity_id,
                master_title
            into
                l_org_dest_id,
                l_master_orgentity_id,
                l_master_title
            from
                gom_process_master
            where
                    master_id = l_master_id
                and revision = l_revision;

            if l_org_dest_id is not null then 
			    --Fetch the destination name for current revsion

                begin --CUST-1935

                    select
                        master_title
                    into l_master_dest_name
                    from
                        gom_process_master
                    where
                            master_id = l_org_dest_id
                        and current_revision = 1;

                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Auto-scheduled. Updated ICSR Report submission not required as destination is incorrect'
                            ,
                            p_pending_jobs => null
                        );

                        return;
                end;

            else
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Auto-scheduled. Updated ICSR Report submission not required as destination is not set',
                    p_pending_jobs => null
                );

                gom_complete_wf_step_bot(p_instance_id);
                return;
            end if;

			--Check if the current destination is not same as initial destination
            if l_master_dest_name <> l_dest_name then

				--Create the submission record
                gom_newsubmission(
                    p_territory             => null,
                    p_duedate               => null,
                    p_created               => current_timestamp,
                    p_lastchanged           => current_timestamp,
                    p_regreportid           => null,
                    p_sdbicsrid             => null,
                    p_sdbrulename           => null,
                    p_submissionreqrecordid => null,
                    p_orgentity_dest        => l_org_dest_id,
                    p_submission_id         => l_submission_id, -- Returns the submission record ID  
                    p_submission_type       => null,
                    p_master_wf_id          => l_workflow_id,
                    p_master_coreprocess    => 3, -- Submissions  
                    p_report_form           => l_type_id,
                    p_parent_id             => l_master_id,
                    p_master_user_id        => null,
                    p_master_orgentity_id   => l_master_orgentity_id,
                    p_master_title          => ' Auto-scheduled. Updated ICSR: ' || l_master_title,
                    p_master_study_id       => null,
                    p_master_notes          => null,
                    p_blind                 => null,
                    p_privacy               => null,
                    p_rule_id               => null,
                    p_rule_downgrade        => null, -- Initial submission - should never be a downgrade 
                    p_icsr_revision         => l_revision
                );  
				--Strat the submission workflow
                gom_wf_new_task_instance(
                    task_id                => gom_get_first_wf_task_id(l_workflow_id),
                    workflow_id            => null,
                    processrecord_id       => l_submission_id,
                    processrecord_revision => 1
                );

                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Auto-scheduled. Updated ICSR Report submission successful',
                    p_pending_jobs => null
                );

                gom_complete_wf_step_bot(p_instance_id);
            else
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Auto-scheduled. Updated ICSR Report submission not required as destination is same as initial'
                    ,
                    p_pending_jobs => null
                );

                gom_complete_wf_step_bot(p_instance_id);
            end if;

        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Auto-scheduled. Updated ICSR Report submission not required as initial destination is not ' || l_dest_name
                ,
                p_pending_jobs => null
            );

            gom_complete_wf_step_bot(p_instance_id);
        end if;

    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Auto-scheduled. Updated ICSR Report submission not required as this is intital case',
            p_pending_jobs => null
        );

        gom_complete_wf_step_bot(p_instance_id);
    end if;
exception
    when others then
        halo_db_logger.write_log('ICSR',
                                 'HALO',
                                 null,
                                 'GOM_SUBMIT_ICSR_TO_SOURCE',
                                 4,
                                 'ERROR: GOM_SUBMIT_ICSR_TO_SOURCE - Auto-scheduled. Updated ICSR: '
                                 || l_master_id
                                 || ' '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Auto-scheduled. Updated ICSR Report submission failed. ' || dbms_utility.format_error_backtrace(),
            p_pending_jobs => null
        );

end;
/

