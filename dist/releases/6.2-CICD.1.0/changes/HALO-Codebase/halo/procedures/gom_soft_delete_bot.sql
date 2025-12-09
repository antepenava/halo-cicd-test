-- liquibase formatted sql
-- changeset HALO:1764324958568 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_soft_delete_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_soft_delete_bot.sql:null:4c90b8117b66ca9f5a7bdeb7f97cc89e3c439ea2:create

create or replace procedure halo.gom_soft_delete_bot (
    p_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation soft deletes Data Retention Records
--                     The automation is configured via System configuration > Timereg switches
-- Input/Output:       N/A (should run scheduled)
-- Version:            1.0 
-- Changes:            1.0, Created (SHG) 2021-05-19
------------------------------------------------
    v_master_id        number := gom_get_instance_master_id(p_instance_id);
    v_master_parent_id number := 0;
    v_master_title     varchar2(255) := null;
begin
  --Step 1: Fetch the Details of record - Retention configuration Records 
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
  
  --Step 2: Soft Delete the records in MASTER table by setting MASTER_DEACTIVATED = 1 where MASTER_ID = V_MASTER_PARENT_ID

    update gom_process_master
    set
        master_deactivated = 1
    where
        master_id = v_master_parent_id;

    gom_wf_instance_allcomplete(
        instance_id   => p_instance_id,
        dueby         => null,
        processeddate => current_timestamp
    );
    gom_write_log('INFO: GOM_SOFT_DELETE_BOT: Record soft deleted successfully');
exception
    when others then
        gom_write_log('ERROR: GOM_SOFT_DELETE_BOT failed to run. ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_SOFT_DELETE_BOT: An unexpected error occured.'
        where
            wf_task_instance_id = p_instance_id;

end;
/

