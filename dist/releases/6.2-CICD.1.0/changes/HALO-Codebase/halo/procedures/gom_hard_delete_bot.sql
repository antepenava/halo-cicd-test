-- liquibase formatted sql
-- changeset HALO:1764324934942 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_hard_delete_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_hard_delete_bot.sql:null:7f41cf9416a78be7b22acb4139c428b4278ddba5:create

create or replace procedure halo.gom_hard_delete_bot (
    p_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation HARD deletes Data Retention Records (NOT YET IN USE)
--                     The automation is configured via System configuration > Timereg switches
-- Input/Output:       N/A (should run scheduled)
-- Version:            1.0 
-- Changes:            1.0, Created (SHG) 2021-05-19
------------------------------------------------
    v_master_id        number := gom_get_instance_master_id(p_instance_id);
    v_master_parent_id number := 0;
    v_master_title     varchar2(255) := null;
begin
  --Step 1: Fetch the Details of input Data collection programs - Retention configuration Records 
    begin
        select
            gm.master_parent_id,
            gm.master_title
        into
            v_master_parent_id,
            v_master_title
        from
            gom_process_master gm
        where
                gm.current_revision = 1
            and gm.master_id = v_master_id;

    exception
        when others then
            v_master_parent_id := 0;
            v_master_title := null;
    end;
  
  --Step 2: Hard Delete the records from MASTER & CHILD table where MASTER_ID = V_MASTER_PARENT_ID
    delete from gom_process_child
    where
        child_id = v_master_parent_id;

    delete from gom_process_master
    where
        master_id = v_master_parent_id;

    gom_wf_instance_allcomplete(
        instance_id   => p_instance_id,
        dueby         => null,
        processeddate => current_timestamp
    );
    gom_write_log('INFO: GOM_HARD_DELETE_BOT: Records deleted successfully');
exception
    when others then
        gom_write_log('ERROR: GOM_HARD_DELETE_BOT failed to run. ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_HARD_DELETE_BOT: An unexpected error occured.'
        where
            wf_task_instance_id = p_instance_id;

end;
/

