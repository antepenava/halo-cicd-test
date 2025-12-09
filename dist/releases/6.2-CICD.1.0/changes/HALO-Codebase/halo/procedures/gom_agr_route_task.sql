-- liquibase formatted sql
-- changeset HALO:1764246457354 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_agr_route_task.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_agr_route_task.sql:null:73a9f7ee0542c8ce92cc2d2844594d10e6141ca0:create

create or replace procedure halo.gom_agr_route_task /******************************************************************************************************************
File Name     : GOM_AGR_ROUTE_TASK
Purpose       : To Route Agreement to specific task as coming in the request JSON
Input         : p_wf_task_instance_id
Change Log    : Sudarshan Hegde, 4-AUG-2022 Created Jira ID: HLP-1962
                Sudarshan Hegde,02-SEP-2022 Created Jira ID: HLP-2199
******************************************************************************************************************/ (
    p_wf_task_instance_id in number
) as

    p_master_id       number := gom_get_instance_master_id(p_wf_task_instance_id);
    v_errorstring     varchar2(4000);
    agr_row_type      gom_agreements%rowtype := null;
    l_agreement_wf_id integer;
    l_pv_clause_wf_id number;
    wf_agr_name       varchar2(300) := '';
    wf_pv_clause_name varchar2(300) := '';
    arg_status        varchar2(300) := '';
    v_task_id         number := 0;
begin
    begin
        select
            *
        into agr_row_type
        from
            gom_agreements
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when no_data_found then
            v_errorstring := 'No AGREEMENT exists in AGREEMENT table for master_id :'
                             || p_master_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
        when too_many_rows then
            v_errorstring := 'Multiple AGREEMENT row exists in AGREEMENT table for master_id :'
                             || p_master_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
        when others then
            v_errorstring := 'Error occured when fetching AGREEMENT record from AGREEMENT table for master_id :'
                             || p_master_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
    end;

    begin
        wf_agr_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'AGREEMENT_WORKFLOW');
        select
            wf_id
        into l_agreement_wf_id
        from
            gom_wf
        where
            upper(wf_name) = upper(wf_agr_name);

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Agreement workflow not configured. Could not route task., error occured.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Configuration missing. Could not find value for AGREEMENT_WORKFLOW under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
    end;

    begin
        wf_pv_clause_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'PV_CLAUSE_WORKFLOW');
        select
            wf_id
        into l_pv_clause_wf_id
        from
            gom_wf
        where
            upper(wf_name) = upper(wf_pv_clause_name);

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'PV Clause workflow not configured. Could not route task., error occured.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Configuration missing. Could not find value for PV_CLAUSE_WORKFLOW under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
    end;

    begin
        select
            dbms_lob.substr(dataelement_value, 300)
        into arg_status
        from
            gom_master_metadata
        where
                dataelement_name = 'WORKFLOWSTATUS'
            and master_id = p_master_id
            and master_revision = agr_row_type.revision;

    exception
        when no_data_found then
            v_errorstring := 'No Agreement status to indentify task. ' || sqlerrm;
            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed Fetching Agreement status could not route task., error occured.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Error occured.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
    end;

    begin
        select
            wf_task_id
        into v_task_id
        from
            gom_wf_tasks
        where
                wf_id = l_agreement_wf_id
            and upper(wf_task_name) = upper(arg_status);

        if ( v_task_id != gom_wf_current_task_id(p_master_id) ) then
            gom_complete_wf_step_new_task(
                p_wf_task_instance_id => p_wf_task_instance_id,
                p_wf_next_task_id     => v_task_id,
                p_completed_time      => current_date
            );
        end if;

    exception
        when no_data_found then
            v_task_id := null;
            v_errorstring := arg_status
                             || ' Task is not present for Agreement:  '
                             || wf_agr_name
                             || '. '
                             || sqlerrm;
            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Could not route task., error occured.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Could not route task., error occured. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                     v_errorstring);
            return;
    end;

exception
    when others then
        v_errorstring := substr(sqlerrm, 1, 2000);
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Could not route task., error occured.',
            p_pending_jobs => 0
        );

        halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ROUTE_TASK', 4,
                                 v_errorstring);
        halo_db_logger.write_log('AGREEMENT',
                                 'HALO',
                                 'AGREEMENT',
                                 'GOM_AGR_ROUTE_TASK',
                                 4,
                                 dbms_utility.format_error_backtrace());

end gom_agr_route_task;
/

