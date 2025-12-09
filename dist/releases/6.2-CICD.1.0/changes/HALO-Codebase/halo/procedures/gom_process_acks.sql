-- liquibase formatted sql
-- changeset HALO:1764246505745 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_acks.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_acks.sql:null:72104e8770a79412429f4a5eacd389e0d82b4c30:create

create or replace procedure halo.gom_process_acks (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Processes incoming acknowledgments (Automator)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2020-08-10 Created (MHP) 
------------------------------------------------  

    v_master_id number := gom_get_instance_master_id(p_instance_id);
    v_ackcode   varchar2(10);
begin 
    -- Note: GOM_GET_E2B_FILES runs as a background job to pickup acknowledgment files and populate ack data into the Submission records
    -- Check if an ack. has been received for the current record

    begin
        select
            child_char255_6
        into v_ackcode
        from
            gom_process_child
        where
                child_id = v_master_id
            and page_id = 116
            and child_current_revision = 1;

    exception
        when no_data_found then
            return; -- still no ack - skip
    end;

    if v_ackcode is not null then
        if v_ackcode = 'AA'
        or v_ackcode = '1'
        or v_ackcode = '01' then
            gom_complete_wf_step_bot(p_instance_id);
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Acknowledgment processed successfully.',
                p_pending_jobs => null
            );

        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed acknowledgment received - please see details in the Submission details form > Transmission details'
                ,
                p_pending_jobs => null
            );
        end if;

    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_PROCESS_ACKS - Error processing submission '
                      || v_master_id
                      || ' ' || sqlerrm);
end;
/

