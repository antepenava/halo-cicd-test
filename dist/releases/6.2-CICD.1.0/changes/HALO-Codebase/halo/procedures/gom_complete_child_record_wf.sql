-- liquibase formatted sql
-- changeset HALO:1764324915552 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_complete_child_record_wf.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_complete_child_record_wf.sql:null:916f62da385522ae305f325c602270b85bc0aa69:create

create or replace procedure halo.gom_complete_child_record_wf (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Completes the workflow of all child records linked to the current record via master_parent_id
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2022-10-04 Created (JD) 
------------------------------------------------  
    v_master_id        number := gom_get_instance_master_id(p_instance_id);
    v_no_child_rec     number;
    v_no_child_rec_upd number := 0;
begin 
/*count open child records*/
    select
        count(*)
    into v_no_child_rec
    from
        gom_process_master child_rec
    where
            child_rec.master_parent_id = v_master_id
        and child_rec.current_revision = 1
        and nvl(child_rec.master_deactivated, 0) = 0
        and nvl(child_rec.master_workflow_complete, 0) = 0;

    if v_no_child_rec > 0 then
        for z in (
            select
                child_rec.master_id,
                gom_wf_current_task_inst_id(child_rec.master_id) child_instance_id
            from
                gom_process_master child_rec
            where
                    child_rec.master_parent_id = v_master_id
                and child_rec.current_revision = 1
                and nvl(child_rec.master_deactivated, 0) = 0
                and nvl(child_rec.master_workflow_complete, 0) = 0
        ) loop
            update gom_wf_task_instance
            set
                wf_task_instance_notes = 'GOM_COMPLETE_CHILD_RECORD_WF: Workflow auto-completed by parent record ' || v_master_id
            where
                wf_task_instance_id = z.child_instance_id;

            gom_wf_instance_allcomplete(z.child_instance_id);
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPLETE_CHILD_RECORD_WF', 2,
                                     'INFO: GOM_COMPLETE_CHILD_RECORD_WF. Workflow auto-completed for record ' || z.master_id);

            v_no_child_rec_upd := v_no_child_rec_upd + 1;
        end loop;

        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'GOM_COMPLETE_CHILD_RECORD_WF: Auto-completion task completed - '
                                     || v_no_child_rec_upd
                                     || ' child record workflows completed '
                                     || v_master_id
        where
            wf_task_instance_id = p_instance_id;

        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPLETE_CHILD_RECORD_WF', 2,
                                 'INFO: GOM_COMPLETE_CHILD_RECORD_WF - '
                                 || v_no_child_rec_upd
                                 || ' child record workflows have been completed.');

    else
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPLETE_CHILD_RECORD_WF', 2,
                                 'INFO: GOM_COMPLETE_CHILD_RECORD_WF - No child records found ' || v_master_id);
    end if; --v_no_child_rec > 0        
 
    -- Done! Complete the workflow step and move to next task 
    gom_complete_wf_step_bot(p_instance_id);
    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPLETE_CHILD_RECORD_WF', 2,
                             'INFO: GOM_COMPLETE_CHILD_RECORD_WF. End auto-completion process');
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPLETE_CHILD_RECORD_WF', 4,
                                 'ERROR: GOM_COMPLETE_CHILD_RECORD_WF - Error processesing record '
                                 || v_master_id
                                 || ' '
                                 || sqlerrm);

        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_COMPLETE_CHILD_RECORD_WF: Unable process record - please see application error log for details, Record ID: ' || v_master_id
        where
            wf_task_instance_id = p_instance_id;

end;
/

