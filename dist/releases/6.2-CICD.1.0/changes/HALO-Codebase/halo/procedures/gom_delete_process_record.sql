-- liquibase formatted sql
-- changeset HALO:1764324923852 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_delete_process_record.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_delete_process_record.sql:null:a0c09a5533106fd62e78ed3bde0df9eef6c7b97f:create

create or replace procedure halo.gom_delete_process_record (
    p_process_record_id in number
) is 
------------------------------------------------ 
-- Purpose:            Deletes a process record 
-- Input/Output:       p_process_record_id: ID of the process record to delete 
-- Version:            1.0, 2019-05-26 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    v_current_revision number;
begin 
  -- Get new revision ID 
    begin
        select
            revision
        into v_current_revision
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = p_process_record_id;

    exception
        when no_data_found then 
        -- No current process record exists 
            v_current_revision := 0;
    end;

    if v_current_revision > 0 then 
      -- Mark duplicate current row with matching process_record_id, mark the new row as current and mark old row as non-current 

        update gom_process_master
        set
            current_revision = 0,
            master_approved_revision = 0
        where
            master_id = p_process_record_id; 
 
      -- CHILD TABLES 
        update gom_process_child
        set
            child_current_revision = 0
        where
                child_current_revision = 1
            and child_id = p_process_record_id;

        update gom_es
        set
            current_revision = 0
        where
                current_revision = 1
            and es_id = p_process_record_id;

        update gom_orgentities
        set
            current_revision = 0
        where
                current_revision = 1
            and orgentities_id = p_process_record_id; 
     
 
       -- Cleanup open task instances 
        delete from gom_wf_task_instance
        where
                wf_task_processrecordid = p_process_record_id
            and wf_task_instance_completed = 0;

    end if;

exception
    when others then
        gom_write_log('ERROR: An error occurred during deletion of process record '
                      || p_process_record_id
                      || '. ' || sqlerrm);
end;
/

