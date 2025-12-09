-- liquibase formatted sql
-- changeset HALO:1764324911754 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_assign_argus_config_tasks_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_assign_argus_config_tasks_bot.sql:null:2c39c521d43740fba1602fcfb694425825e28782:create

create or replace procedure halo.gom_assign_argus_config_tasks_bot (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation creates a task in the Argus configuration workflow (1261) if the related ICSR reporting rule record is applicable for configuration in Argus. The bot sets the due date and the update type (Create/update or Deactivate) 
-- Input/Output:       p_wf_task_instance_id: ID of the current task (automation step) of the ICSR rule. The bot retrieves the ICSR rule custom tag (CHILD_CHAR255_34) and if the value is 3 (relevant for support team) a workflow is created. 
--                     If the rule is no longer relevant for Argus (custom tag is removed) then start the deactivation workflow on the record.   
-- Changes:            1.0, Created (PSP) 2019-09-24 
------------------------------------------------  

    v_master_parent_id number; -- ICSR rule setup record 
    v_master_duedate   date;
    v_child_customtag  varchar2(255);
    v_org              number;
    v_master_title     gom_process_master.master_title%type;
    v_new_record       number;
    v_wf               number := 1261; -- ID of the new workflow to start (Argus configuration) 
    v_type_deactivate  number := 317; -- Master type ID for deactivation records 
    v_type_update      number := 316; -- Master type ID for update/creation records 
    v_existing_record  number;
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    begin
        select
            gm.master_id,
            gm.master_duedate,
            gc.child_char255_34,
            gm.master_title
        into
            v_master_parent_id,
            v_master_duedate,
            v_child_customtag,
            v_master_title
        from
                 gom_wf_task_instance gi
            join gom_process_master gm
            join gom_process_child gc on gc.child_id = gm.master_id
                                         and gc.child_revision = gm.revision
                                         and gc.page_id = 27 on gm.master_id = gi.wf_task_processrecordid
                                                                and gm.current_revision = 1
        where
            gi.wf_task_instance_id = p_wf_task_instance_id;

    exception
        when no_data_found then
            null; -- will be handled by statement below 
    end;

    v_org := to_number ( gom_get_common_profile_value('Argus configuration BOT', 'Organization') );
    if v_org is null then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ASSIGN_ARGUS_CONFIG_TASKS_BOT', 4,
                                 'ERROR: GOM_ASSIGN_ARGUS_CONFIG_TASKS_BOT failed to start argus configuration task because the configuration of the parameter "Argus configuration BOT > Organization" is incorrect. Please check the system configuration and make sure a valid ID is selected.'
                                 );
    end if; 
   
  -- Check if an existing record exists 
    begin
        select
            master_id
        into v_existing_record
        from
            gom_process_master
        where
                master_wf_id = v_wf
            and master_parent_id = v_master_parent_id
            and current_revision = 1;

    exception
        when no_data_found then
            v_existing_record := null;
    end; 
   
  -- ICSR rule is applicable for Argus configuration - run Argus update/create worfklow 
    if
        v_master_parent_id is not null
        and gom_check_multi_val_lov(v_child_customtag, 3) = 1
        and v_org is not null
    then  
      -- Check if an existing record exists 
        if v_existing_record is null then
            gom_create_new_record(
                p_parent_id      => v_master_parent_id,
                p_wf_coreprocess => 6,
                p_orgentity_id   => v_org,
                p_title          => v_master_title,
                p_wf_id          => v_wf,
                p_type           => v_type_update,
                p_duedate        => v_master_duedate,
                p_new_record     => v_new_record
            );

        else
            gom_restart_workflow(
                p_master_wf_id => 1261,
                p_master_id    => v_existing_record,
                p_territory_id => null,
                p_new_revision => v_new_record,
                p_duedate      => v_master_duedate
            );

            update gom_process_master
            set
                master_type = v_type_update
            where
                    master_id = v_existing_record
                and current_revision = 1;

        end if; 
       
  -- ICSR rule is not applicable for Argus configuration but an existing Argus workflow exists => Re-start workflow and set type to "Deactivate" 
    elsif
        v_master_parent_id is not null
        and gom_check_multi_val_lov(v_child_customtag, 3) = 0
        and v_org is not null
        and v_existing_record is not null
    then
        gom_restart_workflow(
            p_master_wf_id => 1261,
            p_master_id    => v_existing_record,
            p_territory_id => null,
            p_new_revision => v_new_record,
            p_duedate      => v_master_duedate
        );

        update gom_process_master
        set
            master_type = v_type_deactivate
        where
                master_id = v_existing_record
            and current_revision = 1;

    end if;     
   
  -- Complete wf step and move to next step in workflow 
    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ASSIGN_ARGUS_CONFIG_TASKS_BOT', 4,
                                 'ERROR: GOM_ASSIGN_ARGUS_CONFIG_TASKS_BOT failed to run for instance record: '
                                 || p_wf_task_instance_id
                                 || '. Parent ID: '
                                 || v_master_parent_id
                                 || '. '
                                 || sqlerrm);
end;
/

