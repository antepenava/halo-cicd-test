-- liquibase formatted sql
-- changeset HALO:1764246462153 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_clear_page_54_rma_records.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_clear_page_54_rma_records.sql:null:c00a3b2e45f9f2bed53ae76e7367022aea1325cd:create

create or replace procedure halo.gom_clear_page_54_rma_records (
    p_wf_task_instance_id in number default null
) is
------------------------------------------------
-- Purpose:            Nullifies all existing records in the workflow Risk management activities (WF_ID 182)
-- Input/Output:       p_wf_task_instance_id: ID of the current task instance (automation step)
-- Version:            1.0
-- Changes:            1.0, Created (PSP) 2020-11-26
------------------------------------------------ 
begin
    for rec in (
        select
            master_id
        from
            gom_process_master
        where
                nvl(master_deactivated, 0) = 0
            and master_wf_id = 182
    ) loop
        update gom_process_master
        set
            master_notes = master_notes
                           || chr(13)
                           || current_date
                           || ' '
                           || v('APP_USER')
                           || ': '
                           || chr(13)
                           || 'Deleted by automater (GOM_CLEAR_PAGE_54_RMA_RECORDS).'
                           || chr(13),
            master_deactivated = 1
        where
                master_id = rec.master_id
            and current_revision = 1
            and master_wf_id = 182;

    end loop;

    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_CLEAR_PAGE_54_RMA_RECORDS', 4,
                                 'ERROR: GOM_CLEAR_PAGE_54_RMA_RECORDS failed to run for workflow instance '
                                 || p_wf_task_instance_id
                                 || '. '
                                 || sqlerrm);
end;
/

