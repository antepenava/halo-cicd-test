-- liquibase formatted sql
-- changeset HALO:1764324927023 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_argus_icsr_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_argus_icsr_data_insert_call.sql:null:230effa197dff05fbff66b7735a75a43f098b8ac:create

create or replace procedure halo.gom_e2br3_argus_icsr_data_insert_call (
    p_json_text clob
) as   
/******************************************************************************************************  
--  File Name            : H04_GOM_E2BR3_ARGUS_ICSR_DATA_INSERT_CALL.sql  
--  Purpose              : call GOM_E2BR3_ARGUS_ICSR_DATA_INSERT procedure with required parameters to handle new insert, update to existing case   
                           and new revision when case is out of workflow  
--  Input                : JSON text   
--  Created by           : Kranthi Kishore                                                         
--  Modified by          : Shobha Kashyap, 22-MAY-2020  - V2 
--                       : Peter Stroyer Pallesen, 10-Jun-2020 - V3 Added WF ID = 901 filter on selection from master (to make sure that we cannot hit duplicates from other workflows) 
                           Removed call to DBMS which has no use in APEX   
                           Inline commit removed (not needed and may cause negative results if the entire transaction needs to be rolled back) 
                           Exception handling added for select into statements to ensure proper handling if multiple rows are returned 
                           
                         : Peter Stroyer Pallesen, 14-12-2020 - V4 Updated to set HALO workflow state for initial transfer (before, it was only set in subsequent transfers)  
                         : Peter Stroyer Pallesen, 19-04-2021 - V5 Updated workflow to be controlled by system configuration switch
                         : Peter Stroyer Pallesen, 18-06-2022 - Added reset of Attachments on transfer
******************************************************************************************************/
    v_json_text               clob;
    errorstring               varchar2(2000);
    v_state_id                number;
    v_master_id               number;
    v_task_id                 number;
    v_revision                number;
    v_master_id_count         number;
    new_record_id             number;
    v_case_id                 number;
    v_master_url              varchar2(20);
    v_master_wf_complete      number;
    v_wf_task_instance_taskid number;
    v_workflow_id             number := nvl(
        gom_get_common_profile_value('HALO-Safety Integration Config - ICSR', 'Workflow ID'),
        901
    );
begin
    v_json_text := p_json_text;
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace'))); 
   
/*******************************************************New record Insert****************************************************/

    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$'
                    columns (
                        case_id number path '$.CASE_ID',
                        state_id number path '$.STATE_ID'
                    )
                )
        ) loop    
    
        -- Get HALO State ID
            begin
                select
                    gom_e2br3_argus_to_halo_code_decode('ARGUS_WORKFLOW_STATE', case_rec.state_id)
                into v_state_id
                from
                    dual;

            exception
                when others then
                    gom_e2br3_argus_icsr_transfer_log(' ERROR - halo_procedure_call_ICSR_inserts - error when retrieving HALO workflow state. '
                    , sqlerrm);
            end;

            if case_rec.state_id = '1' then
                update gom_process_master
                set
                    master_deactivated = 1
                where
                    master_url = case_rec.case_id;

            end if;

            select
                count(*)
            into v_master_id_count
            from
                gom_process_master
            where
                    master_url = to_char(case_rec.case_id)
                and master_wf_id = v_workflow_id;

            if v_master_id_count = 0 then
                v_revision := 1;
                select
                    gom_process_master_seq.nextval
                into v_master_id
                from
                    dual;

                gom_e2br3_argus_icsr_data_insert(v_json_text, v_master_id, v_revision, 'INSERT');
                if v_state_id is not null then
                    sdb_set_current_wf_task(
                        p_master_id  => v_master_id,
                        p_wf_task_id => v_state_id
                    );
                end if; 
			  
  
/*******************************************************update existing record ****************************************************/
            elsif v_master_id_count > 0 then
                select distinct
                    master_id
                into v_master_id
                from
                    gom_process_master
                where
                        master_url = to_char(case_rec.case_id)
                    and master_wf_id = v_workflow_id;

                select
                    max(revision)
                into v_revision
                from
                    gom_process_master
                where
                        master_url = to_char(case_rec.case_id)
                    and master_wf_id = v_workflow_id;

                select distinct
                    master_workflow_complete
                into v_master_wf_complete
                from
                    gom_process_master
                where
                        revision = v_revision
                    and master_url = to_char(case_rec.case_id)
                    and master_wf_id = v_workflow_id;

                v_master_wf_complete := nvl(v_master_wf_complete, 0);
                if v_master_wf_complete = 0 then  
			   
					--  gom_e2br3_argus_halo_write_transfer_log( ' calling new version', v_MASTER_WF_COMPLETE||'  '||v_revision );  

                    delete from gom_e2br3_h_5_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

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

                    delete from gom_e2br3_d_7_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_8_r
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

                    delete from gom_attachment
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    if v_state_id is not null then
                        sdb_set_current_wf_task(
                            p_master_id  => v_master_id,
                            p_wf_task_id => v_state_id
                        );
                    end if;

                    gom_e2br3_argus_icsr_data_insert(v_json_text, v_master_id, v_revision, 'UPDATE');
                elsif v_master_wf_complete = 1 then
                    v_revision := v_revision + 1;
                    gom_restart_workflow(
                        p_master_wf_id => v_workflow_id,
                        p_master_id    => v_master_id,
                        p_new_revision => v_revision
                    );
                    delete from gom_e2br3_h_5_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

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

                    delete from gom_e2br3_d_7_1_r
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    delete from gom_e2br3_d_8_r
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

                    delete from gom_attachment
                    where
                            master_id = v_master_id
                        and revision = v_revision;

                    if v_state_id is not null then
                        sdb_set_current_wf_task(
                            p_master_id  => v_master_id,
                            p_wf_task_id => v_state_id
                        );
                    end if;

                    gom_e2br3_argus_icsr_data_insert(v_json_text, v_master_id, v_revision, 'UPDATE');
                end if;

            end if;

        end loop;
    end;

exception
    when others then
        errorstring := substr(sqlerrm, 1, 1000);
        gom_e2br3_argus_icsr_transfer_log(' ERROR - halo_procedure_call_ICSR_inserts ', errorstring);
end;
/

