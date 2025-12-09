-- liquibase formatted sql
-- changeset HALO:1764246460169 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_automator_sci_ing_grp_created.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_automator_sci_ing_grp_created.sql:null:308fde893f89e81b5f8c7736f2bbab237ca2bfdc:create

create or replace procedure halo.gom_automator_sci_ing_grp_created (
    p_wf_task_instance_id in number,
    p_master_id           in number default null
) is
/******************************************************************************
   NAME:           GOM_AUTOMATOR_SCI_ING_GRP_CREATED
   PURPOSE:        Calls the required package to handle the PI/SP updates for the creation of a Scientific Ingredient Group
   Input/Output:   p_WF_Task_Instance_ID: Task instance to complete 
   AUTHOR:         David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.1        2023/07/23  lomaxd     2. Fix mixed up calls, cleaned and made consistent with corresponding Automators.
   1.0        2022/10/27  lomaxd     1. Created this procedure
******************************************************************************/

    v_master_id number := nvl(p_master_id,
                              gom_get_instance_master_id(p_wf_task_instance_id));
    v_revision  number := gom_current_prec_revision(v_master_id);
begin
    halo_db_logger.write_log(
        p_modulename    => 'Automation',
        p_username      => v('app_user'),
        p_packagename   => null,
        p_procedurename => 'GOM_AUTOMATOR_SCI_ING_GRP_CREATED',
        p_loglevel      => halo_db_logger.k_ll_debug,
        p_text          => 'BEGIN v_Master_ID='
                  || to_char(v_master_id)
                  || ', v_Revision='
                  || to_char(v_revision)
    );

    event_management.sci_ing_grp_created(
        p_master_id => v_master_id,
        p_revision  => v_revision
    );
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Register new Scientific Ingredient Group creation in the Product Index (automation)',
        p_pending_jobs => 0
    );

    gom_complete_wf_step_bot(p_wf_task_instance_id);
    halo_db_logger.write_log(
        p_modulename    => 'Automation',
        p_username      => v('app_user'),
        p_packagename   => null,
        p_procedurename => 'GOM_AUTOMATOR_SCI_ING_GRP_CREATED',
        p_loglevel      => halo_db_logger.k_ll_info,
        p_text          => 'END v_Master_ID='
                  || to_char(v_master_id)
                  || ', v_Revision='
                  || to_char(v_revision)
    );

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Registration of new Scientific Ingredient Group creation in the Product Index failed.  Please refer to the application error logs for further details.'
            ,
            p_pending_jobs => 0
        );

        halo_db_logger.write_log(
            p_modulename    => 'Automation',
            p_username      => v('app_user'),
            p_packagename   => null,
            p_procedurename => 'GOM_AUTOMATOR_SCI_ING_GRP_CREATED',
            p_loglevel      => halo_db_logger.k_ll_error,
            p_text          => 'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace()
        );

end gom_automator_sci_ing_grp_created;
/

