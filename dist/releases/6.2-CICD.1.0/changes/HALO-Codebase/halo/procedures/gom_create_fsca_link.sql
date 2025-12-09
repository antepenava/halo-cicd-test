-- liquibase formatted sql
-- changeset HALO:1764246466585 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_fsca_link.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_fsca_link.sql:null:c9efa7a6bd5c6c63dc19e2f6f30292b70497c366:create

create or replace procedure halo.gom_create_fsca_link (
    p_instance_id number
) is /******************************************************************************************************   
   File Name            : GOM_CREATE_FSCA_LINK.sql   
   Purpose              : Creates a FSCA MIR Linking 
   Input                : Automator function(Instance Id)    
   Created by          : Version 1, 13-09-2022, Ajay Jain 
   Changes:              1.0, 2020-09-29 Ajay Jain - Removed the section MIR to FSCA
                         2.0, 2023-02-06 PSP, Removed linking on  fsca_nca_coordinating https://insife.atlassian.net/browse/HLP-3569 
                         3.0, 2023-10-12 AJ, Added NCA_REF_NUM for comparison and avoiding comparison based on specific words like 'NA' and Unknown https://insife.atlassian.net/browse/HLP-3086  
******************************************************************************************************/
    l_master_id              number := gom_get_instance_master_id(p_instance_id);
    l_type                   varchar2(20);
    l_target_wf_task_id_fsca number := gom_get_common_profile_value('Device intake FSCA', 'Workflow Task ID');
    l_wf_id                  number;
    l_fsca_master_id         number;
    l_revision               number;
    l_fsca_mfr_internal_num  varchar2(100);
    l_fsca_incidence_ref_num varchar2(100);
    l_fsca_nca_ref_num       varchar2(100);
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    gom_write_log('INFO: GOM_CREATE_FSCA_LINK: l_type ' || l_type);
    select
        wf_id
    into l_wf_id
    from
        gom_wf_tasks
    where
        wf_task_id = l_target_wf_task_id_fsca;

    gom_write_log('INFO: GOM_CREATE_FSCA_LINK: l_wf_id ' || l_wf_id);
    begin
        select
            mai.fsca_mfr_internal_num,
            mai.fsca_incidence_ref_num,
            mai.nca_ref_num
        into
            l_fsca_mfr_internal_num,
            l_fsca_incidence_ref_num,
            l_fsca_nca_ref_num
        from
            mir_admin_info     mai,
            gom_process_master gpm
        where
                gpm.master_id = l_master_id
            and gpm.current_revision = 1
            and gpm.master_id = mai.master_id
            and gpm.revision = mai.revision;

        gom_write_log('INFO: GOM_CREATE_FSCA_LINK: l_fsca_mfr_internal_num '
                      || l_fsca_mfr_internal_num
                      || ' l_fsca_incidence_ref_num ' || l_fsca_incidence_ref_num);
        for rec_link in (
            select
                mai.master_id,
                mai.revision
            from
                mir_admin_info     mai,
                gom_process_master gpm
            where
                    gpm.current_revision = 1
                and gpm.master_id = mai.master_id
                and gpm.revision = mai.revision
                and gpm.master_wf_id <> l_wf_id
                and ( ( l_fsca_mfr_internal_num = mai.fsca_mfr_internal_num
                        and upper(l_fsca_mfr_internal_num) not in ( 'UNKNOWN', 'UNK', 'N/A', 'NOT APPLICABLE', 'NA',
                                                                    'NOT KNOWN', 'N\A', 'TBP', 'TBD', 'NONE',
                                                                    'NOT REPORTED', 'NOT YET ASSIGNED' ) )
                      or ( l_fsca_incidence_ref_num = mai.fsca_incidence_ref_num
                           and upper(l_fsca_incidence_ref_num) not in ( 'UNKNOWN', 'UNK', 'N/A', 'NOT APPLICABLE', 'NA',
                                                                        'NOT KNOWN', 'N\A', 'TBP', 'TBD', 'NONE',
                                                                        'NOT REPORTED', 'NOT YET ASSIGNED' ) )
                      or ( ( l_fsca_nca_ref_num = mai.nca_ref_num
                             and upper(l_fsca_nca_ref_num) not in ( 'UNKNOWN', 'UNK', 'N/A', 'NOT APPLICABLE', 'NA',
                                                                    'NOT KNOWN', 'N\A', 'TBP', 'TBD', 'NONE',
                                                                    'NOT REPORTED', 'NOT YET ASSIGNED' ) )
                           or l_fsca_nca_ref_num in (
                    select
                        nca_ref_fsca_value
                    from
                        mir_nca_ref_fsca
                    where
                        mir_admin_info_id = mai.mir_admin_info_id
                )
                           and upper(l_fsca_nca_ref_num) not in ( 'UNKNOWN', 'UNK', 'N/A', 'NOT APPLICABLE', 'NA',
                                                                  'NOT KNOWN', 'N\A', 'TBP', 'TBD', 'NONE',
                                                                  'NOT REPORTED', 'NOT YET ASSIGNED' ) ) )
        ) loop
            gom_write_log('INFO: GOM_CREATE_FSCA_LINK: l_master_id '
                          || l_master_id
                          || ' rec_link.master_id '
                          || rec_link.master_id
                          || ' rec_link.Revision ' || rec_link.revision);

            master.link_record(
                p_master_id        => l_master_id,
                p_revision         => rec_link.revision,
                p_linked_master_id => rec_link.master_id,
                p_link_type_id     => 6,
                p_reason           => 'Integration'
            );

            gom_write_log('INFO: GOM_CREATE_FSCA_LINK: MASTER.LINK_RECORD Success ');
        end loop;

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'linking FSCA completed successfully',
            p_pending_jobs => 0
        );

        gom_complete_wf_step_bot(p_instance_id);
    exception
        when no_data_found then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'No Records found to be linked',
                p_pending_jobs => 0
            );

            gom_complete_wf_step_bot(p_instance_id);
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to link FSCA TO MIR: ' || sqlerrm,
                p_pending_jobs => 0
            );

            halo_db_logger.write_log('DEVICE',
                                     'HALO',
                                     null,
                                     'GOM_CREATE_FSCA_LINK',
                                     1,
                                     'Failed to link FSCA TO MIR: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());

    end;

    gom_complete_wf_step_bot(p_instance_id);
exception
    when others then
        halo_db_logger.write_log('DEVICE',
                                 'HALO',
                                 null,
                                 'GOM_CREATE_FSCA_LINK',
                                 3,
                                 'Unexpected error link MIR TO FSCA: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());
end;
/

