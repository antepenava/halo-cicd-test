-- liquibase formatted sql
-- changeset HALO:1764246101307 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_validate_elements_count_total.sql
-- sqlcl_snapshot src/database/halo/functions/gom_validate_elements_count_total.sql:null:ab1364b955ad451c97ce58ed27f333a4178a0e79:create

create or replace function halo.gom_validate_elements_count_total (
    p_val_wf_task_id number,
    p_val_master_id  number
) return number is 
------------------------------------------------ 
-- Purpose:            This function counts total number of validation errors (score type 2) on a specific task step (checking validation rules for all enabled pages on the step)
-- Input/Output:       
--                     p_wf_task_id: ID of the task to check for validation errors
-- Changes:            1.0, PSP, 19-08-2021 PSP, JIRA HAL-66
--                     1.1, PSP, 08-12-2021 The field gom_lv.lv_numval2 where lv_refid = 103 repuposed to hide fields (previously used for Confidence score).
--                     1.2  DH,  23-07-2024 Added p_wf_Task_id => p_val_wf_task_id
------------------------------------------------ 
    l_count   number;
    l_currrev number := gom_current_prec_revision(p_val_master_id);
begin
    -- Get all validation errors for the pages included in the step actions
    select
        sum(gom_validate_elements_count(
            p_page_id     => vt.page_id,
            p_master_id   => p_val_master_id,
            p_score_type  => 2,
            p_other_pages => null,
            p_wf_task_id  => p_val_wf_task_id
        ))
    into l_count
    from
        view_wf_tasks vt
    where
        vt.wf_task_id = p_val_wf_task_id;

    return l_count;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_VALIDATE_ELEMENTS_COUNT_TOTAL', 4,
                                 sqlerrm);
end;
/

