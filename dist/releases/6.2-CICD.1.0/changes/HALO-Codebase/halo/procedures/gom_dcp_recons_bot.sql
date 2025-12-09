-- liquibase formatted sql
-- changeset HALO:1764324923678 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_dcp_recons_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_dcp_recons_bot.sql:null:219c8a7f4c550b073c49ba76ac07cfcc9b13cd8b:create

create or replace procedure halo.gom_dcp_recons_bot (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation creates reconciliation tasks for each organization in a Data collection program record. All organizations marked for "Requires Reconciliation?" (CUSTOM_2) will get a reconciliation workflow record 
-- Input/Output:       p_wf_task_instance_id: ID of the current task instance (automation step) of a DCP record 
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2019-09-08 
------------------------------------------------  
    v_existing_record_state number;
    v_dcp_record            number;
    v_master_id             number := gom_get_instance_master_id(p_wf_task_instance_id);
    v_new_task_id           number;
    v_master_title          gom_process_master.master_title%type;
    v_new_revision          number;
    v_recons_record         number;
    cursor recons_organizations is
    select distinct
        gx.orgentity_list orgentity,
        gm.master_title   title
    from
             gom_process_crossref gx
        join gom_process_master gm on gm.master_id = gx.master_id
                                      and gm.revision = gx.master_revision
    where
            gx.custom_2 = 1
        and gx.master_id = v_master_id
        and gx.master_revision = gom_current_prec_revision(v_master_id);

begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    for recons in recons_organizations loop
        gom_create_new_record(
            p_parent_id      => v_master_id,
            p_wf_coreprocess => 7,
            p_study_id       => null,
            p_orgentity_id   => recons.orgentity,
            p_title          => 'Reconciliation of ' || recons.title,
            p_wf_id          => 1183,
            p_description    => '',
            p_comments       => 'Automatic reconciliation record created (by a robot task step called "GOM_DCP_RECONS_BOT")',
            p_new_record     => v_recons_record
        ); 
 
    -- Remove recons mark and mark date for recons 
        update gom_process_crossref
        set
            custom_2 = null,
            custom_3 = to_char(current_date, 'dd-Mon-YYYY')
                       || 'See reconsicliation record '
                       || v_recons_record
        where
                master_id = v_master_id
            and master_revision = gom_current_prec_revision(v_master_id);

    end loop; 
 
  -- Complete wf step and move to next step in workflow 
    gom_complete_wf_step_bot(p_wf_task_instance_id); 
 
    -- Audit call 
  -- GOM_PROCESS_MASTER_AUD_PROC(); 
exception
    when others then
        gom_write_log('ERROR: GOM_DCP_RECONS_BOT failed to run for record '
                      || v_master_id
                      || '. ' || sqlerrm);
end;
/

