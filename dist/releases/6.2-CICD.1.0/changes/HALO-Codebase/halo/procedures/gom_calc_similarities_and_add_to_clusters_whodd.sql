-- liquibase formatted sql
-- changeset HALO:1764246461534 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_calc_similarities_and_add_to_clusters_whodd.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_calc_similarities_and_add_to_clusters_whodd.sql:null:e0293477e0a2a632fc32a337e70eec2b80d8e11b:create

create or replace procedure halo.gom_calc_similarities_and_add_to_clusters_whodd (
    p_instance_id number
)
/* 
------------------------------------------------  
Purpose:  Calculation of similarities and adding to clusters by populating the tables GOM_WHODD_CLUSTERS and GOM_WHODD_CLUSTER_MEMBERS - on the record level
Changes:
Version  Date of change      User: info
1.0      2025-05-13          GK: Creation of the procedure
------------------------------------------------  
*/ is

    l_master_id     number := gom_get_instance_master_id(p_instance_id);
    l_revision      number := gom_current_prec_revision(l_master_id);
    l_error_message varchar2(1000);
begin
    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'BEGIN p_Instance_ID='
                             || to_char(p_instance_id)
                             || ', l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'Calling GOM_UPDATE_TASK_NOTES for p_Instance_ID='
                             || to_char(p_instance_id)
                             || ', l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 0,
        p_notes        => 'Calculation of similarities and adding to clusters started.',
        p_pending_jobs => 0
    );

    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'Calling GOM_REFRESH_WHODD_CLUSTERS1 for l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

    gom_refresh_whodd_clusters1(
        p_master_id => l_master_id,
        p_revision  => l_revision,
        p_temp      => 0
    );
    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'Calling GOM_UPDATE_TASK_NOTES for p_Instance_ID='
                             || to_char(p_instance_id)
                             || ', l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 0,
        p_notes        => 'Calculation of similarities finished successfuly. Adding to clusters started.',
        p_pending_jobs => 0
    );

    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'Calling ADD_TO_GOM_WHODD_CLUSTERS for l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

    add_to_gom_whodd_clusters(
        p_master_id     => l_master_id,
        p_revision      => l_revision,
        p_temp          => 0,
        p_error_message => l_error_message
    );

    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'Calling GOM_UPDATE_TASK_NOTES for p_Instance_ID='
                             || to_char(p_instance_id)
                             || ', l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

    if l_error_message is null then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Calculation of similarities and adding to clusters finished successfuly.',
            p_pending_jobs => 0
        );
    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Calculation of similarities and adding to clusters failed unexpectedly. '
                       || l_error_message
                       || 'Please see the application log for details',
            p_pending_jobs => 0
        );

        return;
    end if;

   ------------------------------            
   -- Complete Automation WF step 
   ------------------------------
    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'Calling GOM_COMPLETE_WF_STEP_BOT for p_Instance_ID='
                             || to_char(p_instance_id)
                             || ', l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

    gom_complete_wf_step_bot(p_instance_id);
    halo_db_logger.write_log(null,
                             'HALO',
                             null,
                             'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                             1,
                             'END p_Instance_ID='
                             || to_char(p_instance_id)
                             || ', l_master_id='
                             || to_char(l_master_id)
                             || ', l_revision='
                             || to_char(l_revision));

exception
    when others then
        halo_db_logger.write_log(null,
                                 'HALO',
                                 null,
                                 'GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD',
                                 4,
                                 'Unexpected error: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Calculation of similarities and adding to clusters failed unexpectedly.  Please see the application log for details'
            ,
            p_pending_jobs => 0
        );

end gom_calc_similarities_and_add_to_clusters_whodd;
/

