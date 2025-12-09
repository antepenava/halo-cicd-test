-- liquibase formatted sql
-- changeset HALO:1764246493256 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_icsr_fu_search.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_icsr_fu_search.sql:null:1cbe7b1df06272964c86c40a8c439cd35a48d83d:create

create or replace procedure halo.gom_icsr_fu_search (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Performs a basic FU detection and linking similar to the more advanced duplicate search automation (GOM_ICSR_DUPLICATE_SEARCH). This automator can run first and the duplicate search later without any conflicts.
--                     If a true FU is found (using WWUID keywords) the case is automatically tagged as Follow-up and added as child to the Intial record
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update. 
-- Changes:            1.0, 2023-08-16 PSP: Created (HLP-5926). Fixed error in the logic when not configuring a target workflow ID.
--					   2.0  2024-07-26 VK: Automator also auto-merges using the same criteria like duplicate search
--                     2.1, 2025-02-26 VK: CUST-1531 Added logic to check and send acks for the inital revision if it's still in workflow pending
------------------------------------------------  

    l_master_id                number := gom_get_instance_master_id(p_instance_id);
    l_master_core_process_id   number;
    l_revision                 number := gom_current_prec_revision(l_master_id);
    l_existingrecnewrevision   number;
    l_error                    clob;
    l_follow_up_tag_value      varchar2(20) := 'Follow up';
    l_automerge_tag_value      varchar2(100) := 'Auto-merge'; -- If applied, case will be auto-merged (for ICSR, additional options apply)
    l_autofollow_up_tag_value  varchar2(20) := 'Automated Follow up'; -- Applied if case is automatically tag as FU
    l_wwuid_tag_context        varchar2(20) := 'WWUID';
    l_master_parent_id         number;
    l_wwuid                    varchar2(500);
    l_dupsearchwf              number := null;
    l_dup_tag_value            varchar2(20) := 'Duplicate';
    l_existinglink             number;
    l_existing_wf_id           number;
    l_existingrepdestination   number; -- Used for comparison of senders (HALO rep. destinations hold the sender!)

    l_automerge                number := -1;
    l_incomingrepdestination   number;
    l_dupsearchskipsamesender  varchar2(5) := nvl(
        halo.gom_get_common_profile_value('Duplicate search (global)', 'Disable auto-merge on same sender'),
        0
    );
    l_restart_workflow_task_id number;
    l_count                    number;
    l_ack_check                number;
begin 
    -- Get duplicate search settings from code list
    begin
        select
            to_number(lv_charval7)
        into l_dupsearchwf
        from
            gom_lv
        where
                lv_refid = 744
            and lv_numval3 = (
                select
                    master_wf_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = l_master_id
            );

    exception
        when others then
            l_dupsearchwf := null;
    end;
    -------------------------------------------
    -- Check if case is a FU (matches WWUID in existing, non-FU, non-Duplicate record). 
    -- We use this tag to make the process uniform across different case types (i.e. Devices, ICSR, etc.)
    -------------------------------------------
    l_error := 'Check if the case has a WWUID';
    begin
        select
            max(keyword)
        into l_wwuid
        from
            gom_process_master_x_keywords
        where
                master_id = l_master_id
            and context = l_wwuid_tag_context
            and keyword is not null;

    exception
        when others then
            null; -- No available WWUID
    end;

    l_error := 'Check if the auto-merge tag is applied to the case';
    l_error := 'WWUID logic ('
               || l_wwuid
               || ')';
    -- If the case has a WWUID, then check if we have an existing case with the same ID
    if length(l_wwuid) > 0 then
        l_error := 'Check if the case is FU to an existing case';
        begin
            select
                master_id,
                master_wf_id,
                master_orgentity_dest_id
            into
                l_master_parent_id,
                l_existing_wf_id,
                l_existingrepdestination
            from
                (
                    select
                        m.master_id,
                        m.master_wf_id,
                        m.master_orgentity_dest_id
                    from
                             gom_process_master_x_keywords x
                        join gom_process_master m on m.master_id = x.master_id
                    where
                            m.current_revision = 1
                        and nvl(m.master_deactivated, 0) = 0
                        and context = l_wwuid_tag_context
                        and keyword = l_wwuid
                        and x.master_id != l_master_id -- Do not find the current case!
                        and ( m.master_wf_id = l_dupsearchwf
                              or ( l_dupsearchwf is null
                                   and m.master_coreprocess = (
                            select
                                wf_coreprocess
                            from
                                gom_wf
                            where
                                wf_id = (
                                    select
                                        master_wf_id
                                    from
                                        gom_process_master
                                    where
                                            master_id = l_master_id
                                        and current_revision = 1
                                )
                        ) ) )
                        and x.master_id not in 
                    -- Exclude existing cases tagged as Follow-up or Duplicate
                         (
                            select
                                master_id
                            from
                                gom_process_master_x_keywords
                            where
                                keyword in ( l_follow_up_tag_value, l_dup_tag_value, l_autofollow_up_tag_value )
                                and context = 'TAG'
                        )
                    order by
                        x.master_id asc -- Get the first record received
                )
            where
                rownum = 1;

        exception
            when others then
                null; -- There should never be more than one record which is not FU and with a specific WWUID - if multiple, do nothing > The case will go to manual dup. search
        end;

            ------------------------
            -- Auto-tag as FU
            ------------------------

        if l_master_parent_id is not null then
            l_error := 'Tag the case as FU to existing case';
            l_error := 'tagging as fu';
                -- Tag the record as FU
            gom_add_keywords(
                p_master_id  => l_master_id,
                p_keyword    => l_autofollow_up_tag_value,
                p_context    => 'TAG',
                p_confidence => 1,
                p_update     => 1
            );

            l_error := 'update notes';

                -- Update the workflow history
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Follow-up search (auto): Record linked as FU to record ID ' || l_master_parent_id,
                p_pending_jobs => null
            ); 

                -- Link the current record as FU (if not already linked)
            select
                count(1)
            into l_existinglink
            from
                gom_process_master_linked_records
            where
                    master_id = l_master_parent_id
                and linked_master_id = l_master_id
                and link_type_id = 3
                and revision = gom_current_prec_revision(l_master_parent_id);

            if l_existinglink = 0 then
                insert into gom_process_master_linked_records (
                    master_id,
                    linked_master_id,
                    link_type_id,
                    reason,
                    revision
                ) values ( l_master_parent_id,
                           l_master_id,
                           3,
                           'Follow-up search',
                           gom_current_prec_revision(l_master_parent_id) );

            end if;

        end if; -- No matching WWUID
    end if;      

	--HLP - 9816
	 -- First, re-evaluate keywords (this part is heavily dependent on the auto-merge keyword, which might have changed due to FU linking made above)
    gom_execute_tags(l_master_id,
                     gom_wf_current_task_id(l_master_id));
    select
        master_orgentity_dest_id
    into l_incomingrepdestination
    from
        gom_process_master
    where
            current_revision = 1
        and master_id = l_master_id;

    -- Check if auto-merge tag is available
    begin
        select
            count(1)
        into l_automerge
        from
            gom_process_master_x_keywords
        where
                master_id = l_master_id
            and keyword = l_automerge_tag_value
            and context = 'TAG';

    exception
        when others then
            l_automerge := 0;
    end;         

        -- Check if sender of the incoming case is identical to the sender of the existing case OR if it is a device case - if not, skip auto-processing
    if
        l_master_parent_id is not null
        and ( (
            nvl(l_existingrepdestination, 0) = nvl(l_incomingrepdestination, -1)
            and l_dupsearchskipsamesender = 0
        )

            -- Device logic 
        or l_automerge > 0 )
    then
        l_error := 'Auto-merge > Complete new record step';

        ------------------------------
        -- FU logic for E2B's only - including nullifications
        ------------------------------
        l_error := 'Auto-merge > Completing workflow on the existing record..';

        -- Complete the workflow on the existing record
        if gom_wf_current_task_inst_id(l_master_parent_id) is not null then
         --check if the ack was sent already for the existing record CUST-1531
            begin
                select
                    count(1)
                into l_count
                from
                    gom_attachment
                where
                        master_id = l_master_parent_id
                    and description in ( 'Positive Acknowledgment', 'Negative Acknowledgment' );

                if l_count = 0 then
                    gom_autocode_icsr(gom_wf_current_task_inst_id(l_master_parent_id));
                    gom_validate_elements(p_master_id => l_master_parent_id);
                    gom_execute_tags(p_master_id => l_master_parent_id);
                    select
                        count(1)
                    into l_ack_check
                    from
                        gom_process_master_x_keywords
                    where
                            master_id = l_master_parent_id
                        and keyword = 'Negative ack';
               --Pass master_id and not instance so that the record is not pushed forward by GOM_SUBMIT_REPORT
                    if l_ack_check >= 1 then
                        gom_generate_neg_ack_e2b_r3(
                            p_instance_id => null,
                            p_master_id   => l_master_parent_id
                        );
                    else
                        gom_generate_pos_ack_e2b_r3(
                            p_instance_id => null,
                            p_master_id   => l_master_parent_id
                        );
                    end if;

                end if;

            exception
                when others then
                    null;
            end;

            gom_wf_instance_allcomplete(instance_id => gom_wf_current_task_inst_id(l_master_parent_id));
        end if;

        l_error := 'Auto-merge > Start new revision (clone). Master ID: '
                   || l_master_id
                   || '. new Master ID (parent): '
                   || l_master_parent_id;

        -- Clone the record into the existing record as a NEW revision
        l_existingrecnewrevision := gom_new_proc_rec_revision(
            p_process_record_id     => l_master_id,
            p_new_process_record_id => l_master_parent_id,
            p_productandeventmode   => 0
        );
        --Set the dest_id of the FU record CUST-709
        update gom_process_master
        set
            master_orgentity_dest_id = (
                select
                    master_orgentity_dest_id
                from
                    gom_process_master
                where
                        master_id = l_master_id
                    and current_revision = 1
            )
        where
                master_id = l_master_parent_id
            and revision = l_existingrecnewrevision;
        -- set the case type of parent case, which is missing for migrated cases  CUST-801       
        update gom_process_master a
        set
            a.master_type = (
                select
                    b.master_type
                from
                    gom_process_master b
                where
                        b.master_id = l_master_id
                    and b.current_revision = 1
            )
        where
                a.master_id = l_master_parent_id
            and a.revision = l_existingrecnewrevision
            and a.master_type is null;
        -- Copy attachments
        gom_copy_s3_files_to_record(
            p_master_id        => l_master_id,
            p_target_master_id => l_master_parent_id
        );
        l_error := 'Auto-merge > Start existing rec. workflow';

        -- Fetch the task id where the workflow should restart.
        begin
            select
                lv_numval3
            into l_restart_workflow_task_id
            from
                gom_lv
            where
                    lv_refid = 100129
                and lv_numval2 = l_existing_wf_id;

        exception
            when no_data_found then
                l_restart_workflow_task_id := gom_get_first_wf_task_id(l_existing_wf_id);
        end;

        -- Start the workflow
        gom_wf_new_task_instance(
            task_id                => l_restart_workflow_task_id,
            processrecord_id       => l_master_parent_id,
            processrecord_revision => l_existingrecnewrevision
        );  
        -- Update the workflow history
        gom_update_task_notes(
            p_instance_id  => gom_wf_current_task_inst_id(l_master_parent_id),
            p_flag         => null,
            p_notes        => 'Case upversioned with automatic follow-up from Record ID ' || l_master_id,
            p_pending_jobs => null
        ); 

        --Close the FU record and move it to the ejection WF
        gom_wf_instance_allcomplete(instance_id => gom_wf_current_task_inst_id(l_master_id));
        update gom_process_master
        set
            master_wf_id = (
                select
                    nvl(lv_numval4,(
                        select
                            master_wf_id
                        from
                            gom_process_master
                        where
                                master_id = l_master_id
                            and current_revision = 1
                    ))
                from
                    gom_lv
                where
                        lv_refid = 100129
                    and lv_numval2 = (
                        select
                            master_wf_id
                        from
                            gom_process_master
                        where
                                master_id = l_master_id
                            and current_revision = 1
                    )
            )
        where
                master_id = l_master_id
            and current_revision = 1;

    elsif l_master_parent_id is not null then
        gom_update_task_notes(
            p_instance_id  => gom_wf_current_task_inst_id(l_master_id),
            p_flag         => 1,
            p_notes        => 'Auto-merging not applicable - continuing the workflow)',
            p_pending_jobs => null
        );
    end if;

    gom_complete_wf_step_bot(p_instance_id);
    return;
exception
    when others then
        gom_write_log('ERROR: GOM_ICSR_FU_SEARCH - Error processing record '
                      || l_master_id
                      || ' ' || sqlerrm);
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Follow-up search failed: ' || l_error,
            p_pending_jobs => null
        );

end;
/

