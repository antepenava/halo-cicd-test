-- liquibase formatted sql
-- changeset HALO:1764246457711 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_assign_icsr_to_organization.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_assign_icsr_to_organization.sql:null:6a8a97d0424266cce9e5df530c02fe224d8aff77:create

create or replace procedure halo.gom_assign_icsr_to_organization (
    p_instance_id number
) is 
------------------------------------------------  
-- Purpose:            This automation assigns a record to the appropriate organization (internal) based on the country of the ICSR (first, attemp using prim. report country, then try event country/ies)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update  
-- Changes:            1.0, 2023-06-26 POC
    
------------------------------------------------   
    l_master_id number := gom_get_instance_master_id(p_instance_id);
    l_assignorg number;
begin 
    -- Get existing assignment (if any)
    begin
        select
            master_orgentity_id
        into l_assignorg
        from
            gom_process_master
        where
                master_id = l_master_id
            and current_revision = 1;

    end;
    -- Find assign org. using the reporter country
    begin
        -- Get the organization with country matching the reporter country of the ICSR (get org. with lowest ID for multiple)
        select
            min(master_id)
        into l_assignorg
        from
                 gom_process_master m
            join gom_process_master_x_territory x on x.gxt_master_id = m.master_id
                                                     and x.gxt_revision = m.revision
        where
                m.current_revision = 1
            and nvl(m.master_deactivated, 0) = 0
            and m.master_wf_id = 83
            and x.gxt_territory_id in (
                select
                    (
                        select
                            territory_id
                        from
                            view_territories
                        where
                            iso2char = c_2_r_3
                            or upper(territory) in (
                                select
                                    upper(keyword)
                                from
                                    gom_process_master_x_keywords
                                where
                                    master_id = l_master_id
                            )
                    )
                from
                    gom_process_master icsr
                    left join gom_e2br3_c_2_r    r on r.master_id = icsr.master_id
                                                   and r.revision = icsr.revision
                                                   and icsr.master_id = l_master_id
            );

    exception
        when others then
            l_assignorg := null;
    end;

    if l_assignorg is not null then 
        -----------------------------------------------------------            
        -- Complete Automation WF step and move to next  
        ----------------------------------------------------------- 
        update gom_process_master
        set
            master_orgentity_id = l_assignorg
        where
                current_revision = 1
            and master_id = l_master_id;

        gom_complete_wf_step_bot(p_instance_id);
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Case assigned to organization ('
                       || l_assignorg
                       || ')',
            p_pending_jobs => 0
        );

    else
        gom_complete_wf_step_bot(p_instance_id);
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'No organization found matching the reporter country - please assign case manually',
            p_pending_jobs => 0
        );

    end if;

exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ASSIGN_ICSR_TO_ORGANIZATION', 4,
                                 'ERROR: GOM_ASSIGN_ICSR_TO_ORGANIZATION: '
                                 || l_master_id
                                 || ' '
                                 || sqlerrm);

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to lookup organization',
            p_pending_jobs => 0
        );

end;
/

