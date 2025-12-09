-- liquibase formatted sql
-- changeset HALO:1764324943221 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_page34_set_eu_flag.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_page34_set_eu_flag.sql:null:8567a52c190eb6979fd80cfc46f87a620e004467:create

create or replace procedure halo.gom_page34_set_eu_flag (
    p_wf_task_instance_id in number default null
) is
------------------------------------------------
-- Purpose:            Sets the the EU flag on Page 34 child records according to the following logic: 
--                     Set the flag (CHILD_NUM_20) to Yes (1), if the record title (license) exists in at least one record where the territory is an EU country
-- Input/Output:       p_wf_task_instance_id: ID of the current task instance (automation step) of a Training setup record
-- Version:            1.0
-- Changes:            1.0, Created (PSP) 2020-10-07
--                     2.0, Updated to use drug code instead of license title (ingredient)  (PSP) 2021-02-08
------------------------------------------------ 

begin
       -- Refresh materialized views
    dbms_mview.refresh('MV_GOM_PAGE34_EU_LICENCES');
        -- Reset
    update gom_process_child
    set
        child_num_20 = 0
    where
            page_id = 34
        and child_current_revision = 1
        and child_id in (
            select
                master_id
            from
                gom_process_master
            where
                    current_revision = 1
                and master_wf_id = 801
                and nvl(master_deactivated, 0) = 0
        );
        -- Update
    update gom_process_child
    set
        child_num_20 = 1
    where
            page_id = 34
        and child_current_revision = 1
        and child_id in (
            select distinct
                current_lic.child_id
            from
                     mv_gom_page34_eu_licences current_lic
                join mv_gom_page34_eu_licences other_lic on other_lic.regions = 'Europe (EEA)'
                                                            and regexp_replace(other_lic.license_no,
                                                                               '['
                                                                               || chr(1)
                                                                               || '-'
                                                                               || chr(47)
                                                                               || ','
                                                                               || chr(58)
                                                                               || ','
                                                                               || chr(59)
                                                                               || ']',
                                                                               '') = regexp_replace(current_lic.license_no,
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
                and master_wf_id = 801
        );
         
   /* Audit log entries are currently handled by a daily backend job (midnight)
      for rec in (select child_id from gom_process_child join gom_process_master on master_id = child_id and revision = child_revision and nvl(master_deactivated, 0) = 0 and page_id = 34 and child_current_revision = 1 )
       loop
                 GOM_PROCESS_MASTER_AUD_PROC(rec.child_id); 
                 GOM_PROCESS_CHILD_AUD_PROC(rec.child_id); 
       end loop;
    */
    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_PAGE34_SET_EU_FLAG failed to run for workflow instance '
                      || p_wf_task_instance_id
                      || '. ' || sqlerrm);
end;
/

