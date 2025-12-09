-- liquibase formatted sql
-- changeset HALO:1764324927447 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_icsr_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_icsr_data_insert_call.sql:null:ee2f4932307754c49e29dc6fca26571a1ab631d0:create

create or replace procedure halo.gom_e2br3_icsr_data_insert_call (
    p_json_text               clob,
    p_new_master_id           out number,
    p_presigned_url_list      out clob,
    p_presigned_filename_list out clob
) as   
/******************************************************************************************************  
--  File Name            : GOM_E2BR3_ICSR_DATA_INSERT.sql  
--  Purpose              : call GOM_E2BR3_ICSR_DATA_INSERT procedure with required parameters to handle new insert, update to existing case   
                           and new revision when case is out of workflow . This procedure created as part of HALO 2.3 Release
--  Input                : JSON text   
--  Created by           : Kranthi Kishore                                                         
--  Modified by          : Version 2, Shobha Kashyap, 22-MAY-2020
--                       : Version 3, Peter Stroyer Pallesen, 10-Jun-2020 - V3 Added WF ID = 901 filter on selection from master (to make sure that we cannot hit duplicates from other workflows) 
                           Removed call to DBMS which has no use in APEX   
                           Inline commit removed (not needed and may cause negative results if the entire transaction needs to be rolled back) 
                           Exception handling added for select into statements to ensure proper handling if multiple rows are returned  
                         : Version 4, Peter Stroyer Pallesen, 14-12-2020 - V4 Updated to set HALO workflow state for initial transfer (before, it was only set in subsequent transfers)  
                         : Version 5, Peter Stroyer Pallesen, 07-04-2021
                             Updated to skip new revision creation if the received state ID is blank. A new switch is added which allow to override (disable) the workflow ID. If the switch is 
                             enabled, HALO will not make any updates to revisions / workflow states even if received from ArisG.
                             System configuration > Intake workflow mode > Skip workflow updates
                           Version 6, Peter Stroyer Pallesen, 02-05-2021 Added call to GOM_E2BR3_ICSR_DATA_INSERT_KR for new revisions 
                           Version 7, Peter Stroyer Pallesen, 31-08-2021 Added return functions to pass presigned URLs for attachments back to caller 
                           Version-8, 28-08-2021, Peter Stroyer Pallesen, Updated due to addition of p_presigned_url_list and p_presigned_filename_list JIRA HAL-37 
                           Version-9, 13-09-2021, Peter Stroyer Pallesen, minor consolidation updates (formatting only)
                           Version-9.1 22-11-2021, Peter Stroyer Pallesen, disabled Updates. Added dynamic lookup of workflow ID
                           Version 9.2 29-11-2021, Peter Stroyer Pallesen, added sys. config switch for V_SUPPORT_UPDATES
                           Version 9.3 02-12-2021, 
                                - Added ability to start the record in a specific workflow step
                                - Added ability to set the record type (based on switch)
                                - Added ability to import case as FU (based on input parameter)
                           Version 9.4 24-04-2022 PSP, Minor logging update (log workflow ID)
                           Version 9.5 08-05-2022 PSP, Added V_CHINA_FIELDS_IN_HALO, Updated the deactivated/re-activated code to avoid that all revisions are updated.
                           Version 9.6 19-05-2022 PSP, Updated pull of existing case ID to check current revision only (bug fix). Bug fix for FU overwrite.
                           Version 10.0, 2022-06-08 PSP JIRA-HLP-1360 Updated to support automation skip (leaves the automations to backend job rather than running realtime). p_run_automations - default is 1 (run automations) 
                           Version 10.1, 2022-09-27 PSP: https://insife.atlassian.net/browse/HLP-2372 - Updated workflow routing logic (Added V_NO_UPVERSIONING and added p_wf_task_id parameter in call to ICSR INSERT) 
                                                        Updated to avoid errors if multiple, existing cases are present with the same source ref (use latest when this scenario occurs)
                           Version 11, 18-06-2022 Peter Stroyer Pallesen, Added gom_attachment to list of tables to reset 
                           Version 12, 01-01-2023 Peter Stroyer Pallesen, https://insife.atlassian.net/browse/HLP-2643 Added case_id JSON element when looking up existing cases (for backewards compatibility with Argus)
                           Version 13, 04-27-2023 Peter Stroyer Pallesen, https://insife.atlassian.net/browse/HLP-4678 Updated to clear attachments when doing a non-revision update (update in same version)
                           Version 14, 25-09-2023 Peter Stroyer Pallesen, HLP-6389, added p_run_automations = 0 for the update section (When restarting workflow).
                           Version 15, 07-11-2023 PSP, HLP-6976, Added DELETE FROM GOM_EVENT_LISTEDNESS  WHERE master_id=v_master_id AND revision=v_revision;
                           Version 16, 16-01-2024 Stjepan B. https://insife.atlassian.net/browse/HLP-7145 added deactivation of child records.

******************************************************************************************************/
    v_json_text                 clob;
    v_errorstring               varchar2(2000);
    v_state_id                  number;
    v_master_id                 number;
    v_no_upversioning           number;
    v_task_id                   number;
    v_revision                  number;
    v_existing_master_id        number;
    v_presigned_url_list        clob;
    v_presigned_filename_list   clob;
    v_presigned_source_file_url clob;
    v_new_record_id             number;
    v_case_num                  varchar2(255);
    v_master_wf_complete        number;
    v_wf_task_instance_taskid   number;
    v_support_updates           number := nvl(
        gom_get_common_profile_value('Intake workflow mode', 'Support update mode'),
        1
    ); /* Defaults to 1 for backwards compatibilty */
    v_debug                     varchar2(255);
    v_ignore_wf_mode            varchar2(100) := gom_get_common_profile_value('Intake workflow mode', 'Skip workflow updates');
    v_korea_fields_in_halo      varchar2(1) := nvl(
        gom_get_common_profile_value('Intake workflow mode', 'Korea fields maintained in HALO'),
        1
    );
    v_china_fields_in_halo      varchar2(1) := nvl(
        gom_get_common_profile_value('Intake workflow mode', 'China fields maintained in HALO'),
        1
    );
    v_autocode                  varchar2(1) := nvl(
        gom_get_common_profile_value('Intake workflow mode', 'Auto-code ICSR on intake'),
        0
    );
    v_intake_workflow_id        number;
    k_ll_debug                  constant number := 1;
    k_ll_info                   constant number := 2;
    k_ll_warn                   constant number := 3;
    k_ll_error                  constant number := 4;
begin
    v_json_text := p_json_text;
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    halo_db_logger.write_log('REST',
                             'HALO',
                             null,
                             'GOM_E2BR3_ICSR_DATA_INSERT_CALL',
                             1,
                             'Start case import - '
                             || dbms_lob.substr(p_json_text, 200)
                             || '...');  
   
/*******************************************************New record Insert****************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$'
                    columns (
                        case_num varchar2 path '$.CASE_NUM',
                        case_id varchar2 path '$.CASE_ID',   -- Used for backwards compatibility for the old Argus integrations  
                        wf_activity_id varchar2 path '$.WF_ACTIVITY_ID'
                    )
                )
        ) loop
            v_case_num := case_rec.case_num;
            v_existing_master_id := null;
            v_no_upversioning := null; -- Populated by Intake Workflow task mapping > Skip up-versioning?

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_info,
                                     'Importing case '
                                     || v_case_num
                                     || '. Workflow Activity ID: '
                                     || case_rec.wf_activity_id);

            if v_ignore_wf_mode != '1' then
                begin
                    select distinct
                        lv_numval2,
                        lv_charval3
                    into
                        v_state_id,
                        v_no_upversioning
                    from
                        gom_lv
                    where
                            lv_refid = 620
                        and lv_charval1 = case_rec.wf_activity_id;

                exception
                    when others then
                        v_state_id := null;
                        v_errorstring := 'Workflow state not available - workflow / revisioning is ignored. ' || sqlerrm;
                        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_error,
                                                 v_errorstring);
                end;
            else
                v_state_id := null;
            end if;
	  
        -- Check if the case number is already present in HALO (If multiple, pick latest)
            select
                max(master_id)
            into v_existing_master_id
            from
                gom_process_master
            where
                ( source_system_ref = case_rec.case_num
                  or source_system_ref = case_rec.case_id )
                and master_coreprocess = 1
                and current_revision = 1;   
           
	    ---------------------------
        -- If case is newly created source database then Insert new record in HALO
        ---------------------------
            if v_existing_master_id is null
               or v_support_updates = 0 then
                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_info,
                                         'Creating new case for ' || v_case_num);

                v_revision := 1;
                gom_e2br3_icsr_data_insert(v_json_text, v_master_id, v_revision, 'INSERT', v_new_record_id,
                                           v_presigned_url_list, v_presigned_filename_list, v_state_id); 
            
         -- If source case is in deleted state then nullify the case and if case is undeleted in state unnullify the case in HALO
                if case_rec.wf_activity_id = '1' then -- Deleted
                    update gom_process_master
                    set
                        master_deactivated = 1
                    where
                            master_id = v_existing_master_id
                        and master_coreprocess = 1
                        and current_revision = 1;

                    update gom_process_master
                    set
                        master_deactivated = 1
                    where
                            master_parent_id = v_existing_master_id
                        and current_revision = 1;

                else
                    update gom_process_master
                    set
                        master_deactivated = 0
                    where
                            master_id = v_existing_master_id
                        and master_coreprocess = 1
                        and current_revision = 1;

                end if; 
		
            -- Auto-code case if enabled
                if v_autocode = 1 then
                    event_management.icsr_updated(v_new_record_id,
                                                  gom_current_prec_revision(v_new_record_id));
                end if;
            
            -- Set workflow in HALO / Added in V4 of the code
                if v_state_id is not null then
                    sdb_set_current_wf_task(
                        p_master_id       => v_new_record_id,
                        p_wf_task_id      => v_state_id,
                        p_run_automations => 0
                    );
                end if; 
            
        ---------------------------
        -- If the existing case updated in Source database then delete all table records and Insert new records  
        ---------------------------
            elsif
                v_existing_master_id is not null
                and v_support_updates = 1
            then
                select distinct
                    master_id,
                    master_wf_id
                into
                    v_master_id,
                    v_intake_workflow_id
                from
                    gom_process_master
                where
                        master_id = v_existing_master_id
                    and master_coreprocess = 1
                    and current_revision = 1;

                select
                    max(revision)
                into v_revision
                from
                    gom_process_master
                where
                        master_id = v_existing_master_id
                    and master_wf_id = v_intake_workflow_id
                    and current_revision = 1;

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_info,
                                         'Updating existing case for '
                                         || v_case_num
                                         || ' with master ID '
                                         || v_master_id
                                         || ' (Revision '
                                         || v_revision
                                         || ')');

                select distinct
                    master_workflow_complete
                into v_master_wf_complete
                from
                    gom_process_master
                where
                        revision = v_revision
                    and master_id = v_existing_master_id
                    and master_wf_id = v_intake_workflow_id
                    and current_revision = 1;

                v_master_wf_complete := nvl(v_master_wf_complete, 0);
                if v_master_wf_complete = 0 then
                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_info,
                                             'Run ongoing workflow logic for '
                                             || v_case_num
                                             || ' with master ID '
                                             || v_master_id
                                             || ' (Revision '
                                             || v_revision
                                             || ')');

                    delete from gom_e2bfda_b_4_k_20_fda_19_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2bfda_b_4_k_20
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_h_5_r
                    where
                            master_id = v_master_id
                        and revision = v_revision
                        and ( h_5_r_1b not in ( 'ZH' )
                              or v_china_fields_in_halo = 0 );

                    delete from gom_e2br3_h_3_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_h
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_f_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_2_3_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_7_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_9_i
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_4_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_device
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_dev_mfr_inv
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_10_7_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_10_8_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_10_8_r_substance
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_7_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_8_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_8_r_substance
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_9_2_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_9_4_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_e
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_e_x_references
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_1_6_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_1_9_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_1_10_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_5_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_4_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_2_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_x_references
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_attachment
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_event_listedness
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_dev_similar_incidents
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_dev_si_period
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_event_adjudication
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_info,
                                             'CALLING IMPORT PKG AFTER DELETION');
                    gom_e2br3_icsr_data_insert(v_json_text, v_master_id, v_revision, 'UPDATE', v_new_record_id,
                                               v_presigned_url_list, v_presigned_filename_list, v_state_id); 
                
                -- Insert korea fields from previous revision (handled in HALO) if HALO manages Korea fields
                    if v_korea_fields_in_halo = 1 then
                        gom_e2br3_icsr_data_insert_kr(
                            p_master_id => v_master_id,
                            p_revision  => v_revision,
                            p_dml_type  => 'UPDATE'
                        );
                    end if;      
                -- Insert China fields from previous revision (handled in HALO) if HALO manages China fields
                    if v_china_fields_in_halo = 1 then
                        gom_e2br3_icsr_data_insert_china(
                            p_master_id => v_master_id,
                            p_revision  => v_revision,
                            p_dml_type  => 'UPDATE'
                        );
                    end if;
                -- Auto-code case if enabled
                    if v_autocode = 1 then
                        event_management.icsr_updated(v_master_id, v_revision);
                    end if;
                    if v_state_id is not null then
                        sdb_set_current_wf_task(
                            p_master_id       => v_master_id,
                            p_wf_task_id      => v_state_id,
                            p_run_automations => 0
                        );
                    end if; 
                -- If source case is in deleted state then nullify the case and if case is undeleted in state unnullify the case in HALO

                    if case_rec.wf_activity_id = '1' then
                        update gom_process_master
                        set
                            master_deactivated = 1
                        where
                                master_id = v_existing_master_id
                            and master_coreprocess = 1
                            and current_revision = 1;

                        update gom_process_master
                        set
                            master_deactivated = 1
                        where
                                master_parent_id = v_existing_master_id
                            and current_revision = 1;

                    else
                        update gom_process_master
                        set
                            master_deactivated = 0
                        where
                                master_id = v_existing_master_id
                            and master_coreprocess = 1
                            and current_revision = 1;

                    end if; 
				  
                -- If workflow is completed then create new revision and update state ID - if an ArisG state ID is provided. If the API is called without state details, then just update data.
                -- After initiation of new revision, copy fields handled in HALO into the new revision (Korea)
                elsif v_master_wf_complete = 1 then
                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_info,
                                             'Run completed workflow logic for '
                                             || v_case_num
                                             || ' with master ID '
                                             || v_master_id
                                             || ' (Revision '
                                             || v_revision
                                             || ')');  
            
               -- Restart if a workflow state id is provided
                    if
                        v_state_id is not null
                        and nvl(v_no_upversioning, 0) != 1
                    then
                        v_revision := v_revision + 1;
                        select
                            master_wf_id
                        into v_intake_workflow_id
                        from
                            gom_process_master
                        where
                                master_id = v_master_id
                            and current_revision = 1;

                        gom_restart_workflow(
                            p_master_wf_id    => v_intake_workflow_id,
                            p_master_id       => v_master_id,
                            p_new_revision    => v_revision,
                            p_run_automations => 0
                        );

                    end if;

                    delete from gom_e2bfda_b_4_k_20_fda_19_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2bfda_b_4_k_20
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_h_5_r
                    where
                            master_id = v_master_id
                        and revision = v_revision
                        and ( h_5_r_1b not in ( 'ZH' )
                              or v_china_fields_in_halo = 0 );

                    delete from gom_e2br3_h_3_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_h
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_f_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_2_3_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_7_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_9_i
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_4_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k_device
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_dev_mfr_inv
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_g_k
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_10_7_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_10_8_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_10_8_r_substance
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_7_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_8_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_8_r_substance
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_9_2_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_9_4_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_e
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_e_x_references
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_1_6_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_1_9_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_1_10_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_5_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_4_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_2_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_c_x_references
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_attachment
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_event_listedness
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_dev_similar_incidents
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_dev_si_period
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_event_adjudication
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    gom_e2br3_icsr_data_insert(v_json_text, v_master_id, v_revision, 'UPDATE', v_new_record_id,
                                               v_presigned_url_list, v_presigned_filename_list, v_state_id);

                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_info,
                                             'Run Korea- and China special logic for '
                                             || v_case_num
                                             || ' with master ID '
                                             || v_master_id
                                             || ' (Revision '
                                             || v_revision
                                             || ')');  
            
                -- Insert korea fields from previous revision (handled in HALO) if HALO manages Korea fields
                    if v_korea_fields_in_halo = 1 then
                        gom_e2br3_icsr_data_insert_kr(
                            p_master_id => v_master_id,
                            p_revision  => v_revision,
                            p_dml_type  => 'UPDATE'
                        );
                    end if;      
                -- Insert China fields from previous revision (handled in HALO) if HALO manages China fields
                    if v_china_fields_in_halo = 1 then
                        gom_e2br3_icsr_data_insert_china(
                            p_master_id => v_master_id,
                            p_revision  => v_revision,
                            p_dml_type  => 'UPDATE'
                        );
                    end if;
                -- Auto-code case if enabled
                    if v_autocode = 1 then
                        event_management.icsr_updated(v_master_id, v_revision);
                    end if;
                    if
                        v_state_id is not null
                        and nvl(v_no_upversioning, 0) != 1
                    then
                        sdb_set_current_wf_task(
                            p_master_id       => v_master_id,
                            p_wf_task_id      => v_state_id,
                            p_run_automations => 0
                        );
                    end if; 
                 
                -- If source case is in deleted state then nullify the case and if case is undeleted in state unnullify the case in HALO

                    if case_rec.wf_activity_id = '1' then
                        update gom_process_master
                        set
                            master_deactivated = 1
                        where
                                master_id = v_existing_master_id
                            and master_coreprocess = 1
                            and current_revision = 1;

                        update gom_process_master
                        set
                            master_deactivated = 1
                        where
                                master_parent_id = v_existing_master_id
                            and current_revision = 1;

                    else
                        update gom_process_master
                        set
                            master_deactivated = 0
                        where
                                master_id = v_existing_master_id
                            and master_coreprocess = 1
                            and current_revision = 1;

                    end if;

                end if;

            end if;

        end loop;
    end;

    halo_db_logger.write_log('REST',
                             'HALO',
                             null,
                             'GOM_E2BR3_ICSR_DATA_INSERT_CALL',
                             k_ll_info,
                             'End import of '
                             || dbms_lob.substr(p_json_text, 200)
                             || '...');  
-- Return parameters
    p_new_master_id := v_new_record_id;
    p_presigned_url_list := v_presigned_url_list;
    p_presigned_filename_list := v_presigned_filename_list;
    commit;
exception
    when others then
        v_errorstring := substr(
            dbms_utility.format_error_backtrace(),
            1,
            1000
        );
        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_CALL', k_ll_error,
                                 'Case ID: '
                                 || v_case_num
                                 || '. '
                                 || v_errorstring
                                 || ' '
                                 || v_debug);

        commit;
end;
/

