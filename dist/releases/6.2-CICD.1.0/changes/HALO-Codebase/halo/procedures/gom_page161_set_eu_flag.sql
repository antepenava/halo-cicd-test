-- liquibase formatted sql
-- changeset HALO:1764324943131 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_page161_set_eu_flag.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_page161_set_eu_flag.sql:null:04988cf35abc172030fd249ceb1e8809f042a98a:create

create or replace procedure halo.gom_page161_set_eu_flag (
    p_wf_task_instance_id in number default null
) is
------------------------------------------------
-- Purpose:            Sets the the EU flag on Page 161 child records according to the following logic: 
--                     Set the flag (CHILD_NUM_1) to Yes, if the DRUG CODE is found in a product license record (FAMILY NAME, LICENSE NUMBER) and the DRUG code contains "BAY"
-- Input/Output:       p_wf_task_instance_id: ID of the current task instance (automation step)
-- Version:            1.0
-- Changes:            1.0, Created (PSP) 2020-10-07
--                     2.0, Updated filter - removing check on product family codes
--                     3.0, Updated to filter on EEA (required after update of the filter on MV_GOM_PAGE34_EU_LICENCES) 
------------------------------------------------ 
begin
       -- Refresh materialized views
    dbms_mview.refresh('MV_GOM_PAGE34_EU_LICENCES');
    dbms_mview.refresh('MV_GOM_PAGE161_DRUG_CODES');
        -- Reset flag
    update gom_process_child
    set
        child_num_1 = 0
    where
            page_id = 161
        and child_current_revision = 1
        and child_id in (
            select
                master_id
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
        );
            
        -- Update flag    
    update gom_process_child
    set
        child_num_1 = 1
    where
            page_id = 161
        and child_current_revision = 1
        and child_id in (
            select distinct
                codes.child_id
            from
                     mv_gom_page161_drug_codes codes
                join mv_gom_page34_eu_licences lic on lic.regions = 'Europe (EEA)'
                                                      and regexp_replace(lic.license_no,
                                                                         '['
                                                                         || chr(1)
                                                                         || '-'
                                                                         || chr(47)
                                                                         || ','
                                                                         || chr(58)
                                                                         || ','
                                                                         || chr(59)
                                                                         || ']',
                                                                         '') = regexp_replace(codes.drugcode,
                                                                                              '['
                                                                                              || chr(1)
                                                                                              || '-'
                                                                                              || chr(47)
                                                                                              || ','
                                                                                              || chr(58)
                                                                                              || ','
                                                                                              || chr(59)
                                                                                              || ']',
                                                                                              '')
        )
        and child_id in (
            select
                master_id
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
        );
      /* Audit log entries are currently handled by a daily backend job (midnight)
      for rec in (select child_id from gom_process_child join gom_process_master on master_id = child_id and revision = child_revision and nvl(master_deactivated, 0) = 0 and page_id = 161 and child_current_revision = 1 )
       loop
                 GOM_PROCESS_MASTER_AUD_PROC(rec.child_id); 
                 GOM_PROCESS_CHILD_AUD_PROC(rec.child_id); 
       end loop;
      */
    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_PAGE161_SET_EU_FLAG failed to run for workflow instance '
                      || p_wf_task_instance_id
                      || '. ' || sqlerrm);
end;
/

