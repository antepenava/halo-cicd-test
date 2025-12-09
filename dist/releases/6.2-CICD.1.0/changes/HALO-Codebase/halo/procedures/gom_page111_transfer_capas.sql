-- liquibase formatted sql
-- changeset HALO:1764324943062 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_page111_transfer_capas.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_page111_transfer_capas.sql:null:7af0c8c5ee4b0bd3c03072e8504cf17725ada636:create

create or replace procedure halo.gom_page111_transfer_capas (
    p_wf_task_instance_id in number default null
) is
------------------------------------------------
-- Purpose:                TRANSFER Finding (Page 111) records --> Audit workflow (Page 42) if: 
                        
                        -- 1) PSMF relevant flag is set to Yes (CHILD_NUM_4 = 1 (Yes)) 
                        -- 2) Audit report ID (CHILD_CHAR255_15) is not already present in the Audit workflow (CHILD_CHAR255_15)
                        -- 3) Status (CHILD_NUM_3) is 1 ("New") or 2 ("New from unlisted audit")
                        
                        -- UPDATE Find page (111) record --> Audit workflow (Page 32) if 
                        -- 1) Audit report ID (CHILD_CHAR255_15) is already present in the Audit workflow (CHILD_CHAR255_15)
                        
                        
                        -- FIELD MAPPING (Insert only):
                        
                        --  P111_START_DATE (CHILD_DATE_4) => P42 Actual Audit Date (CHILD_DATE_6)
                        --  P111_AUDIT_TITLE (CHILD_CHAR255_4) => Master Title (Audit Title) (MASTER_TITLE)
                        --  P111_AUDIT_REPORT_ID (CHILD_CHAR255_15) => P42_AUDIT_REPORT_ID (CHILD_CHAR255_2)
                        --  P111_FINDING_DATE (CHILD_DATE_3) => P42_Report_Date (CHILD_DATE_2)
                        --  Type is hardcoded to "conducted audit" (100344);
                        --  P111_AUDIT_PLAN_ID (CHILD_CHAR255_6) => P42_AUDIT_ID (CHILD_CHAR255_1)
                        
                        -- FIELD MAPPING (Update and Insert):
                        --  P111_PSMF_RELEVANT (CHILD_NUM_4) => P42_PV_RELATED_MAIN_FINDINGS (CHILD_CHAR255_5) (1 > Yes, else No)
                        --  P111_FINDING_DATE (CHILD_DATE_3) => P42_Report_Date (CHILD_DATE_2)
                        --  P111_AUDIT_PLAN_ID (CHILD_CHAR255_6) => P42_AUDIT_ID (CHILD_CHAR255_1)
                        
                    
-- Input/Output:       p_wf_task_instance_id: ID of the current task instance (automation step) of a Training setup record
-- Version:            1.0
-- Changes:            1.0, Created (PSP) 2020-10-14. Added update of final date
--                     2.0, PSP 2020-11-17: Added update of final date irrespectively of PSMF status  
--                     3.0, PSP 2021-11-31: Removed case sensitvity for "Yes" criteria (update statement)
------------------------------------------------ 
    l_newrecord   number;
    l_exists      number;
    l_master_type number := 100344;
    cursor scope is
    (
        select
            child_date_4,
            child_char255_4,
            child_char255_15,
            child_date_3,
            master_orgentity_id,
            child_num_4,
            child_num_3,
            child_char255_6
        from
                 gom_process_child
            join gom_process_master on master_id = child_id
                                       and revision = child_revision
                                       and current_revision = 1
                                       and nvl(master_deactivated, 0) = 0
                                       and master_wf_id = 741
        where
            page_id = 111 -- Findings
    );

begin
    for rec in scope loop
        begin
            select
                master_id
            into l_exists
            from
                     gom_process_child
                join gom_process_master on master_id = child_id
                                           and revision = child_revision
                                           and nvl(master_deactivated, 0) = 0
            where
                    page_id = 42 -- Audits
                and nvl(child_char255_2, '-') = nvl(rec.child_char255_15, '--')
                and rownum = 1; -- Multiple records should not exist - if so, only one is updated
        exception
            when no_data_found then
                l_exists := null;
        end;

        if
            l_exists is null
            and rec.child_num_4 = 1
            and rec.child_num_3 in ( 1, 2 )
        then -- INSERT

            gom_create_new_record(
                p_parent_id      => null,
                p_wf_coreprocess => 85,
                p_study_id       => null,
                p_org_dest_id    => null,
                p_orgentity_id   => rec.master_orgentity_id,
                p_product_id     => null,
                p_title          => rec.child_char255_4,
                p_wf_id          => 301,
                p_description    => null,
                p_type           => l_master_type,
                p_comments       => null,
                p_duedate        => null,
                p_new_record     => l_newrecord,
                p_master_url     => null,
                p_schedule       => 1
            );

            gom_create_child_record(
                p_child_id        => l_newrecord,
                p_page_id         => 42,
                p_child_date_6    => rec.child_date_4,
                p_child_char255_2 => rec.child_char255_15,
                p_child_date_2    => rec.child_date_3,
                p_child_char255_5 =>
                                   case
                                       when rec.child_num_4 = 1 then
                                           'Yes'
                                       else
                                           'No'
                                   end,
                p_child_char255_1 => rec.child_char255_6
            );

        elsif l_exists is not null then -- UPDATE
            update gom_process_child
            set
                child_char255_5 =
                    case
                        when rec.child_num_4 = 1 then
                            'Yes'
                        else
                            'No'
                    end
            where
                    child_id = l_exists
                and child_current_revision = 1
                and upper(child_char255_5) != 'YES'; -- Once the field has been set to Yes, it is relevant - hence we only "upgrade" and never return to no even if some items are not relevant for PSMF
     
     -- Update dates
            update gom_process_child
            set
                child_date_2 = nvl(rec.child_date_3, child_date_2), -- Overwrite if we have a new value
                child_char255_1 =
                    case
                        when child_char255_1 is null then
                            rec.child_char255_6
                        else
                            child_char255_1
                    end -- Transfer if no existing value
            where
                    child_id = l_exists
                and child_current_revision = 1;

        end if;
  
    
    /* Audit log entries are currently handled by a daily backend job (midnight) */
    -- GOM_PROCESS_MASTER_AUD_PROC(nvl(l_newrecord, l_exists)); 
    -- GOM_PROCESS_CHILD_AUD_PROC(nvl(l_newrecord, l_exists)); 
    end loop;

    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_PAGE111_TRANSFER_CAPAS failed to run for workflow instance '
                      || p_wf_task_instance_id
                      || '. ' || sqlerrm);
end;
/

