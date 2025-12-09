-- liquibase formatted sql
-- changeset HALO:1764324914542 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_calc_similarities_and_add_to_clusters_meddra.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_calc_similarities_and_add_to_clusters_meddra.sql:null:5b3b4f00b41220b6f6fb1377a780c000a883e553:create

create or replace procedure halo.gom_calc_similarities_and_add_to_clusters_meddra (
    p_instance_id number
)
/* 
------------------------------------------------  
Purpose:  Calculation of similarities and adding to clusters by populating the tables GOM_MEDDRA_CLUSTERS and GOM_MEDDRA_CLUSTER_MEMBERS - on the record level
Changes:
   Version  Date of change      User: info
   1.0      2025-04-29          GK: Creation of the procedure
------------------------------------------------  
*/ is

    l_master_id     number := gom_get_instance_master_id(p_instance_id);
    l_revision      number := gom_current_prec_revision(l_master_id);
    l_error_message varchar2(1000);
begin
    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 0,
        p_notes        => 'Calculation of similarities and adding to clusters started.',
        p_pending_jobs => 0
    );

    gom_refresh_meddra_clusters1(
        p_master_id => l_master_id,
        p_revision  => l_revision,
        p_temp      => 0
    );
    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 0,
        p_notes        => 'Calculation of similarities finished successfuly. Adding to clusters started.',
        p_pending_jobs => 0
    );

    add_to_gom_meddra_clusters(
        p_master_id     => l_master_id,
        p_revision      => l_revision,
        p_temp          => 0,
        p_error_message => l_error_message
    );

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
    gom_complete_wf_step_bot(p_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_MEDDRA: '
                      || l_master_id
                      || ' ' || sqlerrm);
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Calculation of similarities and adding to clusters failed unexpectedly. Please see the application log for details'
            ,
            p_pending_jobs => 0
        );

end gom_calc_similarities_and_add_to_clusters_meddra;
/

