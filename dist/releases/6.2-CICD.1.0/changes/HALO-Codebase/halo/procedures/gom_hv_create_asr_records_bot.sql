-- liquibase formatted sql
-- changeset HALO:1764246491591 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_hv_create_asr_records_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_hv_create_asr_records_bot.sql:null:9213a331ba2b1de8450c3177d2ed6390900f21fc:create

create or replace procedure halo.gom_hv_create_asr_records_bot (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Automation procedure schedules annual summary reports for all HV organizations (CUST-209). 
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2024-05-24 Created (JD) 
--                     1.1  2024-09-12 JD: CUST-1395 - changed type of bracket in the generated ASR title from "[]" to "()" because the Azure Mail procedure not finding the MASTER_ID.
--                     2.0  2025-07-08 JD HLP-13780 MHRA Bloods Backport 
------------------------------------------------  
    v_master_id               number := gom_get_instance_master_id(p_instance_id);
    v_master_revision         number := gom_current_prec_revision(gom_get_instance_master_id(p_instance_id));
    v_master_title            varchar2(255);
    v_master_orgentity_id     number;
    v_wf_coreprocess          number;
    v_asr_wf_id               number := gom_get_common_profile_value('Haemovigilance', 'ASR Workflow ID');
    v_asrs_wf_id              number := gom_get_common_profile_value('Haemovigilance', 'ASR Scheduler Workflow ID');
    v_asr_wf_task_id          number;
    v_hvorg_wf_id             number := gom_get_common_profile_value('Haemovigilance', 'HV Organization Workflow ID');
    v_rec_exists              number;
    v_new_master_id           number;
    v_new_master_title        varchar2(255);
    v_new_wf_task_instance_id number;
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace'))); 

    --select core process id 	
    begin
        select
            wf_coreprocess
        into v_wf_coreprocess
        from
            gom_wf
        where
            wf_id = v_asr_wf_id;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to retrieve the workflow details. Please check the configuration',
                p_pending_jobs => 0
            );

            return;
    end;

    --select master title and organization	
    select
        master_title,
        master_orgentity_id
    into
        v_master_title,
        v_master_orgentity_id
    from
        gom_process_master
    where
            master_id = v_master_id
        and current_revision = 1;

    for z in (
        select
            ' ('
            || gm.master_title
            || ')' hv_org_name,
            gm.master_id,
            go.orgentities_email_other,
            go.orgentities_other_contacts
        from
            gom_process_master gm,
            gom_orgentities    go
        where
                gm.master_wf_id = v_hvorg_wf_id
            and gm.current_revision = 1
            and nvl(gm.master_deactivated, 0) = 0
            and gm.master_type in (
                select
                    type_id
                from
                    view_master_types
                where
                        type = 'Haemovigilance Organization'
                    and wf_id = v_hvorg_wf_id
            )
            and gm.master_id = go.orgentities_id
            and gm.revision = go.revision
	--and go.orgentities_email_other is not null
            and go.comment_org like '%NBS%'
            and go.orgentities_other_contacts like '%@%'
    ) loop
        select
            count(1)
        into v_rec_exists
        from
            gom_process_master asr_m
        where
                asr_m.master_parent_id = v_master_id
            and asr_m.master_orgentity_dest_id = z.master_id
            and asr_m.current_revision = 1
            and nvl(asr_m.master_deactivated, 0) = 0
            and asr_m.master_wf_id = v_asr_wf_id;

        if v_rec_exists = 0 then
            v_new_master_title := v_master_title || z.hv_org_name;

			--create RECORD
            gom_create_new_record(
                p_wf_coreprocess => v_wf_coreprocess,
                p_orgentity_id   => v_master_orgentity_id,
                p_title          => v_new_master_title,
                p_wf_id          => v_asr_wf_id,
                p_parent_id      => v_master_id,
                p_org_dest_id    => z.master_id,
                p_schedule       => 0, -- because we want to create the new instance with option p_run_automations = 0 to let the halobot run the ASR generation automator
			--p_recipient => z.orgentities_email_other,
                p_new_record     => v_new_master_id
            );

            for y in (
                select
                    regexp_substr(z.orgentities_other_contacts, '[^; ]+', 1, level) as recipient
                from
                    dual
                connect by
                    regexp_substr(z.orgentities_other_contacts, '[^; ]+', 1, level) is not null
            ) loop
                insert into gom_notifications (
                    notif_id,
                    master_id,
                    master_revision,
                    recipient
                ) values ( gom_notifications_seq.nextval,
                           v_new_master_id,
                           1,
                           y.recipient );

            end loop;

            v_asr_wf_task_id := gom_get_first_wf_task_id(v_asr_wf_id);
            sdb_wf_new_task_instance(
                workflow_id       => v_asr_wf_id,
                task_id           => v_asr_wf_task_id,
                processrecord_id  => v_new_master_id,
                prec_revision     => 1,
                v_instance_id_out => v_new_wf_task_instance_id,
                p_run_automations => 0
            );

        end if;

    end loop;

    update gom_wf_task_instance
    set
        wf_task_instance_notes = 'GOM_HV_CREATE_ASR_RECORDS_BOT: ASR record creation task completed.'
    where
        wf_task_instance_id = p_instance_id; 

	-- Done! Complete the workflow step and move to next task 
    gom_complete_wf_step_bot(p_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_HV_CREATE_ASR_RECORDS_BOT - Error processesing record '
                      || v_master_id
                      || ' - ' || sqlerrm);
end;
/

