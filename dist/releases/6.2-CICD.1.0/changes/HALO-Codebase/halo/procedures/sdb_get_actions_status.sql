-- liquibase formatted sql
-- changeset HALO:1764246561273 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_get_actions_status.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_get_actions_status.sql:null:10dad07b19a3a0bb399bc40b3a9d0402bbe076b9:create

create or replace procedure halo.sdb_get_actions_status is
   ------------------------------------------------
   -- Purpose:            This procedure provides the automation / bot logic for transfer of Action status from the SDB integration includnig creation of new Action records.
   -- Input/Output:       N/A - The procedure must be triggered by an external method (e.g. a database job)
   -- Version:            2.0
   -- Changes:            1.0, 2018-12-13, Created (PSP)
   --                     2.0, 2019-06-23, Security context call updated to use System configuration (PSP)
   --                     3.0, 2019-11-03, PSP Switch for controlling the workflow ID added
   --                     4.0 2020-03-29 PSP: Updated to remove master_territory_id (obsolete in HALO 2.2)
   --                     5.0, 2023_07_02 PSP: Updated to work with HALO 4/5.
   ------------------------------------------------
    v_wf_id               gom_wf.wf_id%type;
    v_wf_task_instance_id gom_wf_task_instance.wf_task_instance_id%type;
    v_process_record_id   gom_process_master.master_id%type;
    v_territory           gom_process_master_x_territory.gxt_territory_id%type;
    v_revision            gom_process_master.revision%type;
   --v_orgentity GOM_PROCESS_MASTER.MASTER_ORGENTITY_ID%Type;
   --v_Created GOM_PROCESS_MASTER.MASTER_CREATETIME%Type;
    v_procallocated       number;
    v_current_task_id     gom_wf_tasks.wf_task_id%type;
    v_new_task_id         gom_wf_tasks.wf_task_id%type;
    v_default_task_id     gom_wf_tasks.wf_task_id%type;
    v_count               number;
   --v_instance_id NUMBER;
    v_new_instance_id     number;
    v_parent_id           number;
    v_action_type         gom_lv.lv_charval2%type;
    v_action_type_id      gom_lv.lv_numval1%type;
   --v_date_open TIMESTAMP;
   --v_date_due TIMESTAMP;
   --v_date_done TIMESTAMP;
    v_territory_id        number;
    v_orgentity_id        number;
    cursor action_data is
    select
        id,
        sdbnumber,
        processed,
        process_record_id,
        seq_num,
        date_open,
        date_due,
        date_done,
        description,
        action_status,
        action_type,
        deleted
    from
        sdb_actions_data
    where
        processed is null
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        id asc;

begin
    gom_set_session_tz();

   -- Set security context
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    for sub_rec in action_data loop
        v_process_record_id := null;
        v_parent_id := null;
        v_revision := null;
        v_territory_id := null;
        v_orgentity_id := null;
        v_procallocated := 1;                                                                                                                                                                -- ICSR
        v_wf_id := to_number ( gom_get_common_profile_value('HALO-Argus Integration Config - FU', 'Workflow ID') );                                                         -- ICSR FOLLOWUP;

      -- Write to log file
        gom_write_log('Processing Action data: "ID": '
                      || sub_rec.id
                      || ', SDBNUMBER":"'
                      || sub_rec.sdbnumber
                      || ', PROCESSED":"'
                      || sub_rec.processed
                      || ', PROCESS_RECORD_ID":"'
                      || sub_rec.process_record_id
                      || ', SEQ_NUM":"'
                      || sub_rec.seq_num
                      || ', DATE_OPEN":"'
                      || sub_rec.date_open
                      || ', DATE_DUE":"'
                      || sub_rec.date_due
                      || ', DATE_DONE":"'
                      || sub_rec.date_done
                      || ', DESCRIPTION":"'
                      || sub_rec.description
                      || ', ACTION_STATUS":"'
                      || sub_rec.action_status
                      || ', ACTION_TYPE":"'
                      || sub_rec.action_type
                      || ', DELETED":"'
                      || sub_rec.deleted || '"');

      -- Get ICSR link
        begin
         -- OBS: Max territory to avoid errors - and ICSR should never have more than one territory assigned
            select
                gm.master_id,
                gm.revision,
                (
                    select
                        max(gxt_territory_id)
                    from
                        gom_process_master_x_territory
                    where
                            gxt_master_id = gm.master_id
                        and gxt_revision = gm.revision
                ),
                gm.master_orgentity_id
            into
                v_parent_id,
                v_revision,
                v_territory_id,
                v_orgentity_id
            from
                gom_process_master gm
            where
                    gm.source_system_ref = sub_rec.sdbnumber
                and gm.current_revision = 1;

        exception
            when no_data_found then
                gom_write_log('Action record processing: No HALO ICSR found for '
                              || sub_rec.sdbnumber || '.');
                v_revision := 1;
        end;

      -- Get HALO internal IDs
        begin
         -- Record type
            v_action_type := gom_get_common_profile_value('HALO-Argus Integration Mappings - Action Type', sub_rec.action_type);
            select
                lv_numval1
            into v_action_type_id
            from
                gom_lv
            where
                    lv_numval2 = v_wf_id
                and lv_refid = 10
                and lv_charval1 = v_action_type;

        exception
            when no_data_found then
                gom_write_log('Action record processing: no type found for : '
                              || sub_rec.action_type || '.');
        end;

      -- Create new Action and task records in HALO if there is no existing action record
        select
            count(master_id)
        into v_count
        from
            gom_process_master
        where
            source_system_ref = sub_rec.sdbnumber
                                || ' ACTION: '
                                || sub_rec.seq_num;

        if v_count > 0 then
            begin
            -- Get Action ID from existing record - An SDB record can only be linked to one HALO ICSR, so using max() is safe
                select
                    max(master_id)
                into v_process_record_id
                from
                    gom_process_master
                where
                    source_system_ref = sub_rec.sdbnumber
                                        || ' ACTION: '
                                        || sub_rec.seq_num;

            exception
                when no_data_found then                                                                                                                               -- No HALO case is linked to this ICSR
                    gom_write_log('Actions record processing: No process record found for  '
                                  || sub_rec.sdbnumber
                                  || ' ('
                                  || sub_rec.seq_num || ').');
            end;

            update gom_process_master
            set
                master_description = sub_rec.description,
                master_duedate = to_date(sub_rec.date_due, 'YYYYMMDD'),
                master_type = v_action_type_id
            where
                    master_id = v_process_record_id
                and current_revision = 1;

        else
         -- Create Action record
            gom_write_log('INFO: Processing Action record: Calling GOM_NEWPROCESSRECORD --> ');
            gom_newprocessrecord(
                p_master_id           => v_process_record_id,
                p_master_user_id      => null,
                p_master_lastchanged  => current_timestamp,
                p_master_createtime   => current_timestamp,
                p_master_orgentity_id => v_orgentity_id,
                p_master_product_id   => null,
                p_master_territory_id => v_territory_id,
                p_master_study_id     => null,
                p_master_title        => 'Action '
                                  || sub_rec.sdbnumber
                                  || '-'
                                  || sub_rec.seq_num
                                  || ' ('
                                  || v_action_type
                                  || ')',
                p_master_description  => sub_rec.description,
                p_master_wf_id        => v_wf_id,
                p_master_notes        => 'Action created from Safety database',
                p_master_duedate      => to_date(sub_rec.date_due, 'YYYYMMDD'),
                p_master_type         => v_action_type_id,
                p_master_coreprocess  => v_procallocated,
                p_master_parent_id    => null
            );

            gom_write_log('Finalized call to GOM_NEWPROCESSRECORD successfully. ACTION record created: ' || v_process_record_id);
            update gom_process_master
            set
                source_system_ref = sub_rec.sdbnumber
                                    || ' ACTION: '
                                    || sub_rec.seq_num
            where
                    current_revision = 1
                and master_id = v_process_record_id;

            master.link_record(
                p_master_id        => v_parent_id,
                p_revision         => v_revision,
                p_linked_master_id => v_process_record_id,
                p_link_type_id     => 5                                                                                                                                     /* Actions */
                ,
                p_reason           => 'Actions API / Integration'
            );

        end if;

      -- If the current SDB state is different from the HALO task then check for a match somewhere in the current workflow. If found then move to that workflow.

      -- Get first (default) workflow task
        begin
            v_default_task_id := gom_get_first_wf_task_id(v_wf_id);
        exception
            when no_data_found then
                gom_write_log('ACTIONS record processing: No default workflow task found for wf_id ' || v_wf_id);
        end;

      -- Get current workflow task
        begin
            v_current_task_id := gom_wf_current_task_id(v_process_record_id);
        exception
            when no_data_found then
                v_current_task_id := null;
        end;

      -- Get new workflow Task - Look for a matching task in HALO (based on lookup in common profiles to map Argus states with HALO states)
        begin
            select
                wf_task_id
            into v_new_task_id
            from
                gom_wf_tasks
            where
                    wf_id = v_wf_id
                and wf_task_name = gom_get_common_profile_value('HALO-Argus Integration Mappings - Action Status', sub_rec.action_status
                );

        exception
            when no_data_found then
                v_new_task_id := null;
        end;

      -- Get current task instance id
        begin
            v_wf_task_instance_id := gom_wf_current_task_inst_id(v_process_record_id);
        exception
            when no_data_found then
                v_wf_task_instance_id := null;
        end;

        if v_new_task_id is not null then
         -- record is not in active workflow -> create new task
            if v_current_task_id is null then
                sdb_wf_new_task_instance(v_new_task_id, v_wf_id, v_process_record_id, v_revision, v_territory,
                                         'Workflow task initiated from Safety DB. SDB No: '
                                         || sub_rec.sdbnumber
                                         || '.', v_new_instance_id);

                gom_write_log('Action record processing - created new task record  ' || v_new_instance_id);
            end if;

         -- New task ID is equal to the existing task -> Complete and move to next workflow task
            if
                v_current_task_id is not null
                and v_new_task_id = v_current_task_id
            then
                sdb_complete_wf_step(v_wf_task_instance_id);
                gom_write_log('Action record processing - Completed task record ' || v_wf_task_instance_id);
                sdb_wf_next_task_instance(v_current_task_id, v_wf_id, v_process_record_id, v_revision, v_territory,
                                          'Workflow task initiated from Safety DB. SDB No: '
                                          || sub_rec.sdbnumber
                                          || '.', v_new_instance_id);

                gom_write_log('Action record processing - created new task record  ' || v_new_instance_id);
            end if;

         -- New task ID is different from the existing task -> Complete, Create & Complete New (from Argus) and move to the next workflow task (bypass intermediate steps)
            if
                v_current_task_id is not null
                and v_new_task_id <> v_current_task_id
            then
                sdb_complete_wf_step(v_wf_task_instance_id);
                gom_write_log('INFO: Action record processing - Completed task record ' || v_wf_task_instance_id);
            -- Create the new task received from Argus
                sdb_wf_new_task_instance(v_new_task_id, v_wf_id, v_process_record_id, v_revision, v_territory,
                                         'Workflow task initiated from Safety DB. SDB No: '
                                         || sub_rec.sdbnumber
                                         || '.', v_new_instance_id);

                sdb_complete_wf_step(v_new_instance_id);
                gom_write_log('INFO: Action record processing - Completed task record ' || v_new_instance_id);
            -- Create next task
                sdb_wf_next_task_instance(v_new_task_id, v_wf_id, v_process_record_id, v_revision, v_territory,
                                          'Workflow task initiated from Safety DB. SDB No: '
                                          || sub_rec.sdbnumber
                                          || '.', v_new_instance_id);

                gom_write_log('INFO: Action record processing - created new task record  ' || v_new_instance_id);
            end if;

        else                                                                                                                                                      -- Trigger default workflow initial task
            if v_current_task_id is null then
                sdb_wf_new_task_instance(v_default_task_id, v_wf_id, v_process_record_id, v_revision, v_territory,
                                         'Workflow task initiated from Safety DB. SDB No: '
                                         || sub_rec.sdbnumber
                                         || '.', v_new_instance_id);

                gom_write_log('INFO: Action record processing - created new task record  ' || v_new_instance_id);
            end if;
        end if;

      -- Update Action record as processed
        update sdb_actions_data
        set
            processed = current_timestamp,
            process_record_id = v_process_record_id
        where
            id = sub_rec.id;

        gom_write_log('INFO: Action record processing - Finalized');
    end loop;

exception
    when others then
        gom_write_log('ERROR: SDB_GET_ACTIONS_STATUS: An unexpected error occurred during check of action status (Action ID): '
                      || v_process_record_id
                      || ' '
                      || substr(sqlerrm, 1, 2000)
                      || '. ' || dbms_utility.format_error_backtrace);
end;
/

