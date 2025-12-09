-- liquibase formatted sql
-- changeset HALO:1764246515444 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_restart_workflow.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_restart_workflow.sql:null:b8f08ce8677a62e76ab3e11e551cd40f2793f172:create

create or replace procedure halo.gom_restart_workflow (
    p_master_wf_id              in number default null,
    p_master_id                 in number,
    p_territory_id              in number default null,
    p_new_revision              out number,
    p_duedate                   in date default null,
    p_restart_children          in number default 0,
    p_productandeventmodeswitch in number default 0,
    p_wf_task_id                in number default null,
    p_run_automations           in number default 1
) is 
------------------------------------------------ 
-- Purpose:            Restart the workflow on an existing process record 
-- Input/Output:        
--        p_master_wf_id: Workflow to start (typically the same as the existing, completed on the record) 
--        p_master_id: ID of the record for which the workflow will be restarted 
--        p_territory_id: Task origin (default is blank) 
--        p_new_revision: Returns the revision of the record after restarting the workflow (the workflow initiation results in a new revision) 
--        p_duedate: The duedate of the new workflow 
--        p_restart_children: Default 0. 1: Restart the workflow of children to the main record. Child records are restarted in their existing workflow. 
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2019-08-06 
--                     2.0 2020-01-08 PSP, Updated to support restart of child records in addition to the main record 
--                     2.1 2022-01-26 PSP, added p_productAndEventModeSwitch
--                     3.0, 2022-07-27 PSP, added support for task id as input parameter https://insife.atlassian.net/browse/HLP-693
--                     4.0, 2023-01-22 PSP, Added p_run_automations to support new scheduling features  (https://insife.atlassian.net/browse/HLP-3563) 
------------------------------------------------  
    l_wf_task_id            number;
    l_wf_id                 number;
    l_territory_id          number;
    l_new_revision          number;
    l_copy_files_to_working number;
    l_instanceoutdummy      number;
     -- Child records in scope 
    cursor l_child_records is
    select
        master_id
    from
        gom_process_master
    where
            current_revision = 1
        and nvl(master_deactivated, 0) = 0
        and master_parent_id = p_master_id
        and p_restart_children = 1;

begin 
      -- Make sure that record is not already in active workflow (if so, skip!) 
    if gom_wf_current_task_inst_id(p_master_id) is null then
        l_wf_id := p_master_wf_id; 
       -- Get existing worflow ID from record if not provided in call 
        if p_master_wf_id is null then
            begin
                select
                    master_wf_id
                into l_wf_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = p_master_id;

            exception
                when no_data_found then
                    gom_write_log('ERROR: GOM_RESTART_WORKFLOW - Unable to find workflow ID for record ' || p_master_id);
            end;

        end if; 
       -- Get task from workflow id  
        l_wf_task_id := p_wf_task_id;
        if l_wf_task_id is null then
            gom_get_wf_info(
                v_wf_id      => l_wf_id,
                v_wf_task_id => l_wf_task_id
            );
        end if;
          -- Create new process record revision
        l_new_revision := gom_new_proc_rec_revision(
            p_process_record_id   => p_master_id,
            p_productandeventmode => p_productandeventmodeswitch
        ); 
       -- Set due date if provided 
        if p_duedate is not null then
            update gom_process_master
            set
                master_duedate = p_duedate
            where
                    master_id = p_master_id
                and revision = l_new_revision;

        end if;

        if l_new_revision is not null then 
         -- Initiate workflow 
            sdb_wf_new_task_instance(
                workflow_id       => l_wf_id,
                task_id           => l_wf_task_id,
                processrecord_id  => p_master_id,
                prec_revision     => l_new_revision,
                v_instance_id_out => l_instanceoutdummy,
                p_run_automations => p_run_automations
            );
        end if; 
       -- Return the new revision number 
        p_new_revision := l_new_revision; 
             -- Copy S3 files into the working file storage 
        if
            p_new_revision is not null
            and gom_get_common_profile_value(
                parameter => 'Onedrive integration',
                key       => 'Root folder'
            ) is not null
        then
            select
                count(1)
            into l_copy_files_to_working
            from
                gom_wf
            where
                    wf_id = l_wf_id
                and wf_upload_to_working_on_init = 1;

            if l_copy_files_to_working = 1 then
                gom_copy_working_files(
                    p_master_id => p_master_id,
                    p_revision  => l_new_revision
                );
            end if;

        end if;

    end if; 
      -- Child records 
    for rec in l_child_records loop 
           -- Make sure that record is not already in active workflow (if so, skip!) 
        if gom_wf_current_task_inst_id(rec.master_id) is null then 
           -- Get existing worflow ID from record 
            begin
                select
                    master_wf_id
                into l_wf_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = rec.master_id;

            end; 
           -- Get task from workflow id  
            gom_get_wf_info(
                v_wf_id      => l_wf_id,
                v_wf_task_id => l_wf_task_id
            ); 
              -- Create new process record revision 
            l_new_revision := gom_new_proc_rec_revision(rec.master_id);
            if p_duedate is not null then
                update gom_process_master
                set
                    master_duedate = p_duedate
                where
                        master_id = rec.master_id
                    and revision = l_new_revision;

            end if;

            if l_new_revision is not null then 
             -- Initiate workflow 
                sdb_wf_new_task_instance(
                    workflow_id       => l_wf_id,
                    task_id           => l_wf_task_id,
                    processrecord_id  => rec.master_id,
                    prec_revision     => l_new_revision,
                    v_instance_id_out => l_instanceoutdummy,
                    p_run_automations => p_run_automations
                );
            end if; 
             -- Copy S3 files into the working file storage 
            if
                p_new_revision is not null
                and gom_get_common_profile_value(
                    parameter => 'Onedrive integration',
                    key       => 'Root folder'
                ) is not null
            then
                select
                    count(1)
                into l_copy_files_to_working
                from
                    gom_wf
                where
                        wf_id = l_wf_id
                    and wf_upload_to_working_on_init = 1;

                if l_copy_files_to_working = 1 then
                    gom_copy_working_files(
                        p_master_id => rec.master_id,
                        p_revision  => l_new_revision
                    );
                end if;

            end if;

        end if;
    end loop;

end;
/

