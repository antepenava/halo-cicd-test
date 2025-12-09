-- liquibase formatted sql
-- changeset HALO:1764246562706 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\test_regintel_api.sql
-- sqlcl_snapshot src/database/halo/procedures/test_regintel_api.sql:null:1b8923710b4432a2f32fc04c190c697d4abbfaa7:create

create or replace procedure halo.test_regintel_api (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            Test Automation for RegIntel API 
-- Input/Output:       N/A 
-- Version:            1.0, 2025-04-17 
-- Changes:            1.0, Created (JD) 
------------------------------------------------  
    v_master_id       number := gom_get_instance_master_id(p_wf_task_instance_id);
    v_master_revision number := gom_current_prec_revision(gom_get_instance_master_id(p_wf_task_instance_id));
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    gom_write_log('INFO: TEST_REGINTEL_API. Start processing');
    prohalo_factorydata.sync_ext_entities(sys_context('halo_ctx', 'HALO_ENTITY_ID'));
    update gom_wf_task_instance
    set
        wf_task_instance_notes = 'TEST_REGINTEL_API: Automation task completed.'
    where
        wf_task_instance_id = p_wf_task_instance_id; 

    -- Done! Complete the workflow step and move to next task 
    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_write_log('ERROR: TEST_REGINTEL_API - Error processesing record '
                      || v_master_id
                      || ' ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'ERROR: TEST_REGINTEL_API'
        where
            wf_task_instance_id = p_wf_task_instance_id;

end;
/

