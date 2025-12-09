-- liquibase formatted sql
-- changeset HALO:1764324865271 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_evnt_prod_line_import.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_evnt_prod_line_import.sql:null:125d816e9a8277cc9698969fc3fd8158a24bf144:create

create or replace package body halo.pkg_mart_evnt_prod_line_import as
/******************************************************************************
    NAME:       PKG_MART_EVNT_PROD_LINE_IMPORT
    PURPOSE:    ETL package for data refresh in Product table ICSR_EVENT_PRODUCT_LINE
    AUTHOR:     Utkarsh

    Ver         Date        Author     Description
    ---------   ----------  ---------  ------------------------------------
    7.2         2025/10/13  AA          HLP-15363: remove the CASE and change the where condition for incident_event_adjudication_result_d
    7.1         2025/09/18  AA          HLP-15167: decode the incident_drug_event_assessment_datasheet_d 
    7.0         2025/07/16  Amit Kr.    HLP-13744: Performance Improvement: Removed logging procedures proc_mart_activity_log & proc_mart_error_log
                                            Used PKG_DIM_AGG_REP_LOG package for activity log and error log
    6.0		    2025/07/10  UKS         HLP-13744: Performance Improvement: Added fetch_size param
                                            Used these below temp tables for aggregated data  
                                            TEMP_ICSR_PROD_EVNT_G_K_9_I_AGG_REP_LOAD
                                            TEMP_ICSR_REC_LVL_AGG_REP_LOAD
                                            TEMP_ICSR_PROD_G_K_R_AGG_REP_LOAD
                                            TEMP_ICSR_KEYWORD_AGG_REP_LOAD
    5.0         2025/05/29  UKS         HLP-13254 Added new columns for African Union
                                            1)INCIDENT_DRUG_WHODD_CODE   
                                            2)INCIDENT_DRUG_WHODD_NAME    
                                            3)INCIDENT_DRUG_WHODD_PRODTYPE       
                                            4)INCIDENT_DRUG_WHODD_ATC_CODE       
                                            5)INCIDENT_DRUG_WHODD_ATC_NAME 
    4.0         2025/01/24  HB          HLP-11396 Added new column incident_event_adjudication_result_d
    3.0         2025/01/13  HB          HLP-10961 Updated the logic for case_intake_id column pass master_id insted of linked_master_id
    2.0         2025/01/13  UKS         HLP-11087: modified logic for columns
                                            1)PRODUCT_NAME_CODED_CONMED
                                            2)PRODUCT_NAME_CODED_INTERACTING
    1.0         2024/07/16  UKS         Created this Procedure
******************************************************************************/

    procedure proc_incr_load (
        p_entity_id  in number,
        p_fetch_size in number default 1
    ) is

        v_db_object     varchar2(4000) := 'PKG_MART_EVNT_PROD_LINE_IMPORT.PROC_INCR_LOAD';
        type master_data_type is record (
                master_id halo.gom_process_master.master_id%type,
                revision  halo.gom_process_master.revision%type,
                entity_id halo.gom_process_master.entity_id%type
        );
        type master_list is
            table of master_data_type;
        fetch_size      number := p_fetch_size;
        v_last_run      timestamp(6);
        v_current_run   timestamp(6);
        v_master_list   master_list;
        v_rows_affected number;
        e_errors        number;
        e_errno         number;
        e_msg           varchar2(4000);
        e_idx           number;
        d_rows_affected number := 0;
        v_sql           varchar2(4000);
        cursor master_id_list is
        select
            master_id,
            revision,
            entity_id
        from
            halo.dimension_refresh
        where
                master_coreprocess = 1
            and entity_id = p_entity_id;

    begin
        gom_set_session_tz;
        
            -- Set context. This ensures that data are pulled for a specific entity
        halo_ctx.set_context(
            p_name  => 'halo_entity_id',
            p_value => p_entity_id
        );

            /***********************START OF MERGE************/
        pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START INCREMENTAL for ' || v_db_object, v_db_object, p_entity_id
        );
        open master_id_list;
        loop
            fetch master_id_list
            bulk collect into v_master_list limit fetch_size;
            exit when v_master_list.count = 0;
            begin
                forall indx in v_master_list.first..v_master_list.last save exceptions
                    merge into halo.icsr_event_product_line tgt
                    using (
                        select
                            incident_master_id,
                            master_orgentity_id,
                            case_intake_id,
                            record_revision,
                            workflow,
                            incident_sender_firstsender,
                            incident_sender_type,
                            incident_sender_organisation,
                            revision_complete,
                            latest_completed_revision,
                            latest_revision,
                            current_workflow_state,
                            assigned_user,
                            to_char(workflow_due_date, 'DD-MON-YYYY HH24:MI:SS')           as workflow_due_date,    --AA Modified (change HH24:MM:SS to HH24:MI:SS)
                            to_char(workflow_completion_date, 'DD-MON-YYYY HH24:MI:SS')    as workflow_completion_date, --AA Modified (change HH24:MM:SS to HH24:MI:SS)
                            to_char(incident_wf_task_due_date, 'DD-MON-YYYY HH24:MI:SS')   as incident_wf_task_due_date,  --AA Modified (change HH24:MM:SS to HH24:MI:SS)
                            to_char(incident_last_modified_date, 'DD-MON-YYYY HH24:MI:SS') as incident_last_modified_date,  --AA Modified (change HH24:MM:SS to HH24:MI:SS)
                            record_revision_deactivated,
                            incident_sender_nullification,
                            incident_sender_nullification_reason,
                            incident_priority,
                            incident_sender_unique_report_id,
                            incident_nonvalid_flag,
                            incident_companysource_number,
                            incident_sender_wwucid,
                            incident_report_type,
                            incident_latest_receipt_date,
                            incident_first_receipt_date,
                            to_char(record_createtime, 'DD-MON-YYYY HH24:MI:SS')           as record_createtime,  --AA Modified (change HH24:MM:SS to HH24:MI:SS)
                            incident_record_created_by_user                                as incident_record_created_by_user,
                            last_task_completed_user,
                            affiliate_incident_creation_date_d,
                            incident_study_type,
                            incident_study_number,
                            incident_study_reg_number_d,
                            incident_study_arm,
                            incident_seriousness,
                            incident_seriousness_fatal_or_lt                               as incident__seriousness_fatal_life_threatening_d
                            ,
                            incident_seriousness_d1,
                                -- incident_listedness_d1                                         AS incident_listedness_d,
                            incident_listedness_d,                                            -- AA Modified (refer HLP-15177)
                            incident_causality_assessment,
                            incident_event_medical_confirmation,
                            incident_event_country_occurred,
                            incident_reporter_country,
                            incident_reporter_qualification                                as incident_reporter_qualification,
                            incident_reporter_organisation                                 as incident_reporter_organisation,
                            incident_reporter_hcp_reported,
                            reporter_name,
                            incident_patient_full_name,
                            incident_patient_age,
                            incident_patient_age_unit,
                            incident_patient_gender,
                            incident_patient_birth_date,
                            incident_patient_age_group,
                            incident_patient_investigation_id,
                            incident_patient_is_prgnnt_flag                                as incident_patient_is_pregnant_flag,
                            incident_patient_death_date,
                            incident_patient_autopsy_flag,
                            incident_patient_death_cause_reported_meddra_code_llt,
                            incident_patient_death_cause_determined_meddra_code_llt,
                            incident_patient_medcial_history_description,
                            incident_patient_medical_history_meddra_code,
                            incident_patient_drug_history_reported_drug,
                            incident_product_id,
                            incident_product_sort_order,
                            incident_drug_reported_name,
                            incident_drug_coded_name_mpid,
                            incident_drug_coded_name,
                            product_group_name,
                            incident_drug_substance_name,
                            incident_drug_substance_group_name,
                            incident_drug_substance_strength_value_d,
                            incident_drug_role,
                            incident_drug_blinding_status,
                            incident_drug_authorisation_id,
                            incident_drug_authorisation_country,
                            incident_drug_authorisation_holder,
                            incident_drug_pharm_form_description,
                            incident_drug_pharm_form_description_distinct,
                            incident_drug_pharm_form_term_id,
                            inc_drug_phar_form_term_id_dist                                as incident_drug_pharm_form_term_id_distinct
                            ,
                            incident_drug_dosage_roa_code_id,
                            incident_drug_dosage_roa_code_id_distinct,
                            incident_drug_dosage_roa_text,
                            incident_drug_dosage_roa_text_distinct,
                            incident_drug_dose_d,
                            incident_drug_dose_distinct_d,
                            incident_drug_dose_interval_d,
                            incident_drug_dose_interval_distinct_d,
                            incident_drug_batch_num,
                            incident_drug_batch_num_distinct,
                            incident_drug_dosage_admin_start_end_date_d,
                            incident_drug_dosage_admin_start_end_date_distinct_d,
                            incident_drug_administration_frequency,
                            incident_drug_administration_frequency_distinct,
                            incident_drug_administration_duration_d,
                            incident_drug_administration_duration_distinct_d,
                            incident_drug_dose_description,
                            incident_drug_dose_description_distinct,
                            incident_drug_dose_cumulative_d,
                            incident_drug_action_taken,
                            incident_drug_additional_info_code,
                            incident_drug_indication,
                            incident_drug_indication_meddra_code,
                            product_name_coded_conmed,
                            product_name_coded_interacting,
                            incident_event_sort_order,
                            incident_event_id,
                            incident_event_as_reported,
                            incident_event_meddra_soc_d,
                            incident_event_meddra_hlgt_d,
                            incident_event_meddra_hlt_d,
                            incident_event_meddra_pt_d,
                            incident_event_meddra_llt_d,
                            incident_event_seriousness_d,
                            incident_event_seriousness_fatal,
                            incident_event_seriousness_life_threatening,
                            incident_event_seriousness_hospitalisation,
                            incident_event_seriousness_disabling,
                            incident_event_seriousness_congential_anomaly,
                            incident_event_seriousness_medically_important,
                            incident_event_outcome,
                            incident_event_start_date,
                            incident_event_stop_date,
                            incident_event_intensity,
                            incident_drug_event_assessment_result_determined_d,
                            incident_drug_event_assessment_result_reported_d,
                            incident_drug_event_assessment_result_worsecase_d,
                            incident_drug_event_listedness_primary,
                            incident_drug_event_assessment_datasheet_d,
								/*CASE
                                    WHEN incident_seriousness = 'Yes' AND susar_charval1 IN ( 1, NULL )
                                        AND incident_listedness_d IN ( 'UNLISTED', 'UNKNOWN' ) THEN
                                        'SUSAR'
                                    ELSE
                                        'Non-SUSAR'
								END  AS susar_d,*/
                            susar_d, -- AA Modified
                            incident_drug_event_start_time_interval_d,
                            incident_drug_event_end_time_interval_d,
                            incident_drug_event_recur,
                            incident_event_duration,
                            incident_drug_event_dechallenge,
                            incident_drug_event_rechallenge,
                            incident_narrative,
                            incident_sender_comments,
                            keyword,
                            keyword_classification,
                            report_type,
                            incident_case_identifier_d,
                            incident_event_adjudication_result_d,
                            entity_id,
                            incident_drug_whodd_code, 
                                --substr(prod_name_type, 1, instr(prod_name_type,'@')-1) AS 
                            incident_drug_whodd_name,
                                --substr(prod_name_type, instr(prod_name_type,'@')+1) AS 
                            incident_drug_whodd_prodtype,
                            atc_code,
                            atc_name
                        from
                            (
                                select
                                    gpm.master_id                                                                         as incident_master_id
                                    ,
                                    gpm.entity_id                                                                         as entity_id
                                    ,
                                    (
                                        select
                                            gpm1.master_title
                                        from
                                            halo.gom_process_master gpm1
                                        where
                                                nvl(gpm1.master_deactivated, 0) = 0
                                            and gpm1.current_revision = 1
                                            and gpm1.master_id = gpm.master_orgentity_id
                                    )                                                                                     as master_orgentity_id
                                    ,
                                    rec_lvl.case_intake_id, -- AA Changed in delta refresh
                                    gpm.revision                                                                          as record_revision
                                    ,
                                        -- (SELECT gwf1.wf_name FROM halo.gom_wf gwf1 WHERE gwf1.wf_id = gpm.master_wf_id)    AS workflow
                                    gwf.wf_name                                                                           as workflow
                                    , --AA Modified
										-- rec_lvl.susar_charval1,
                                    kwrds.susar_flag                                                                      as susar_d,  --AA Modified
                                        /*(
                                            SELECT
                                                lk.lv_charval1
                                            FROM
                                                halo.gom_lv lk
                                            WHERE
                                                    lk.lv_refid = 503
                                                AND lk.lv_numval1 = gec.c_1_8_2
                                        )*/
                                    glv1.lv_charval1                                                                      as incident_sender_firstsender
                                    , --AA Modified
                                        /*(
                                            SELECT
                                                lk.lv_charval1
                                            FROM
                                                halo.gom_lv lk
                                            WHERE
                                                    lk.lv_refid = 505
                                                AND lk.lv_numval1 = gec.c_3_1
                                        )*/
                                    glv2.lv_charval1                                                                      as incident_sender_type
                                    , --AA Modified
                                    gec.c_3_2                                                                             as incident_sender_organisation
                                    ,
                                    decode(gpm.master_workflow_complete, 0, 'No', 'Yes')                                  as revision_complete
                                    ,
                                    decode(gpm.master_approved_revision, 1, 'Y', 'N')                                     as latest_completed_revision
                                    ,
                                    decode(gpm.current_revision, 1, 'Y', 'N')                                             as latest_revision
                                    ,
                                    case
                                        when rec_lvl.wf_task_instance_completed = 0 then
                                            rec_lvl.wf_task_name
                                        else
                                            'COMPLETED'
                                    end                                                                                   as current_workflow_state
                                    ,
                                    gpm.master_user_id                                                                    as assigned_user
                                    ,
                                    gpm.master_duedate                                                                    as workflow_due_date
                                    ,
                                    decode(gpm.master_workflow_complete, 1, rec_lvl.wf_task_instance_completedtime, null) as workflow_completion_date
                                    ,
                                    rec_lvl.wf_task_instance_dueby                                                        as incident_wf_task_due_date
                                    ,
                                    gpm.last_modified_date                                                                as incident_last_modified_date
                                    ,
                                    case
                                        when gpm.master_deactivated = 1 then
                                            'Yes'
                                        else
                                            'No'
                                    end                                                                                   as record_revision_deactivated
                                    ,
                                        /*(
                                            SELECT
                                                lk.lv_charval1
                                            FROM
                                                halo.gom_lv lk
                                            WHERE
                                                    lk.lv_refid = 504
                                                AND lk.lv_numval1 = gec.c_1_11_1
                                        )*/
                                    glv3.lv_charval1                                                                      as incident_sender_nullification
                                    , --AA Modified
                                    gec.c_1_11_2                                                                          as incident_sender_nullification_reason
                                    ,
                                    gpm.master_priority                                                                   as incident_priority
                                    ,
                                    gec.c_1_1                                                                             as incident_sender_unique_report_id
                                    ,
                                    decode(invalid_case, 1, 'Yes', 'No')                                                  as incident_nonvalid_flag
                                    ,
                                    gpm.source_system_ref                                                                 as incident_companysource_number
                                    ,
                                    gec.c_1_8_1                                                                           as incident_sender_wwucid
                                    ,
                                        /*(
                                            SELECT
                                                glv.lv_charval1
                                            FROM
                                                halo.gom_lv glv
                                            WHERE
                                                    glv.lv_refid = 500
                                                AND glv.lv_numval1 = gec.c_1_3
                                        )*/
                                    glv4.lv_charval1                                                                      as incident_report_type
                                    , --AA Modified
                                    case
                                        when regexp_like ( gec.c_1_5,
                                                           '^[[:digit:]]+$' ) then
                                                case
                                                    when length(gec.c_1_5) = 8  then
                                                        to_char(to_date(gec.c_1_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                    when length(gec.c_1_5) = 14 then
                                                        to_char(to_date(gec.c_1_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                    when length(gec.c_1_5) = 6  then
                                                        to_char(to_date(gec.c_1_5, 'YYYYMM'), 'MON-YYYY')
                                                    when length(gec.c_1_5) = 4  then
                                                        to_char(to_date(gec.c_1_5, 'YYYY'), 'YYYY')
                                                    else
                                                        gec.c_1_5
                                                end
                                        else
                                            gec.c_1_5
                                    end                                                                                   as incident_latest_receipt_date
                                    ,  --AA Modified
                                    case
                                        when regexp_like ( gec.c_1_4,
                                                           '^[[:digit:]]+$' ) then
                                                case
                                                    when length(gec.c_1_4) = 8  then
                                                        to_char(to_date(gec.c_1_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                    when length(gec.c_1_4) = 14 then
                                                        to_char(to_date(gec.c_1_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                    when length(gec.c_1_4) = 6  then
                                                        to_char(to_date(gec.c_1_4, 'YYYYMM'), 'MON-YYYY')
                                                    when length(gec.c_1_4) = 4  then
                                                        to_char(to_date(gec.c_1_4, 'YYYY'), 'YYYY')
                                                    else
                                                        gec.c_1_4
                                                end
                                        else
                                            gec.c_1_4
                                    end                                                                                   as incident_first_receipt_date
                                    ,  --AA Modified
                                    gpm.master_createtime                                                                 as record_createtime
                                    ,
                                    gpm.master_created_by                                                                 as incident_record_created_by_user
                                    ,
                                    rec_lvl.wf_task_instance_login_user_id                                                as last_task_completed_user
                                    ,
                                    case
                                        when gpm.master_wf_id != 901 then
                                            to_char(gec.c_1_2, 'DD-MON-YYYY HH24:MI:SS')
                                        else
                                            rec_lvl.affiliate_incident_creation_date_d
                                    end                                                                                   as affiliate_incident_creation_date_d
                                    ,
                                        /*(
                                            SELECT
                                                glv.lv_charval1
                                            FROM
                                                halo.gom_e2br3_c gec_i,
                                                halo.gom_lv      glv
                                            WHERE
                                                    glv.lv_refid = 506
                                                AND glv.lv_numval1 = gec_i.c_5_4
                                                AND gec_i.master_id = gpm.master_id
                                                AND gec_i.revision = gpm.revision
                                                AND gec_i.entity_id = gpm.entity_id
                                        )*/
                                    glv5.lv_charval1                                                                      as incident_study_type
                                    ,
                                    gec.c_5_3                                                                             as incident_study_number
                                    ,
                                    rec_lvl.incident_study_reg_number_d,
                                        /*(
                                            SELECT
                                                lv_charval1
                                            FROM
                                                halo.gom_lv glv
                                            WHERE
                                                    lv_refid = 102573
                                                AND lv_numval1 = gec.study_arm
                                        )*/
                                    glv6.lv_charval1                                                                      as incident_study_arm
                                    ,  --AA Modified
                                        -- CASE
                                        --     WHEN upper(gec_iv.e_i_3_2a) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2b) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2c) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2d) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2e) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2f) = 'TRUE' 
                                        --     THEN 'Yes'
                                        --     ELSE 'No'
                                        -- END                                                                                 AS incident_seriousness,  -- AA needed to verify as in the specs it is mentioned as case level
                                    decode(
                                        nvl((
                                            select
                                                max(
                                                    case
                                                        when(upper(gee1.e_i_3_2a) = 'TRUE'
                                                             or upper(gee1.e_i_3_2b) = 'TRUE'
                                                             or upper(gee1.e_i_3_2c) = 'TRUE'
                                                             or upper(gee1.e_i_3_2d) = 'TRUE'
                                                             or upper(gee1.e_i_3_2e) = 'TRUE'
                                                             or upper(gee1.e_i_3_2f) = 'TRUE') then
                                                            1
                                                        else
                                                            0
                                                    end
                                                )
                                            from
                                                halo.gom_e2br3_e gee1
                                            where
                                                    gee1.master_id = gpm.master_id
                                                and gee1.revision = gpm.revision
                                        ),
                                            0),
                                        1,
                                        'Yes',
                                        'NO'
                                    )                                                                                     as incident_seriousness
                                    ,     --AA Modified Make it case level
                                        -- CASE 
                                        --     WHEN upper(gec_iv.e_i_3_2a) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2b) = 'TRUE' 
                                        --     THEN 'Yes'
                                        --     ELSE 'No'
                                        -- END                                                                                 AS incident_seriousness_fatal_or_lt, -- AA needed to verify as in the specs it is mentioned as case level
                                    case
                                        when nvl((
                                            select
                                                max(
                                                    case
                                                        when upper(gec_iv1.e_i_3_2a) = 'TRUE' then
                                                            1
                                                        when upper(gec_iv1.e_i_3_2b) = 'TRUE' then
                                                            1
                                                        else
                                                            0
                                                    end
                                                )
                                            from
                                                halo.gom_e2br3_e gec_iv1
                                            where
                                                    gec_iv1.master_id = gpm.master_id
                                                and gec_iv1.revision = gpm.revision
                                                and gec_iv1.entity_id = gpm.entity_id
                                                and gec_iv1.id = gec_iv.id
                                            group by
                                                gec_iv1.master_id,
                                                gec_iv1.revision,
                                                gec_iv1.id
                                        ),
                                                 0) = 1 then
                                            'Yes'
                                        else
                                            'No'
                                    end                                                                                   as incident_seriousness_fatal_or_lt
                                    ,  --AA Make it case level
                                        -- CASE
                                        --     WHEN upper(gec_iv.e_i_3_2a) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2b) = 'TRUE' THEN 'SERIOUS (F-LT)'
                                        --     WHEN upper(gec_iv.e_i_3_2c) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2d) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2e) = 'TRUE'
                                        --     OR upper(gec_iv.e_i_3_2f) = 'TRUE' THEN 'SERIOUS (NON-F-LT)'
                                        --     ELSE 'NON-SERIOUS'
                                        -- END                                                                                 AS incident_seriousness_d1,   -- AA needed to verify as in the specs it is mentioned as case level
                                    decode(
                                        nvl((
                                            select
                                                max(
                                                    case
                                                        when upper(gec_iv1.e_i_3_2a) = 'TRUE' then
                                                            2
                                                        when upper(gec_iv1.e_i_3_2b) = 'TRUE' then
                                                            2
                                                        when upper(gec_iv1.e_i_3_2c) = 'TRUE' then
                                                            1
                                                        when upper(gec_iv1.e_i_3_2d) = 'TRUE' then
                                                            1
                                                        when upper(gec_iv1.e_i_3_2e) = 'TRUE' then
                                                            1
                                                        when upper(gec_iv1.e_i_3_2f) = 'TRUE' then
                                                            1
                                                        else
                                                            0
                                                    end
                                                )
                                            from
                                                halo.gom_e2br3_e gec_iv1
                                            where
                                                    gec_iv1.master_id = gpm.master_id
                                                and gec_iv1.revision = gpm.revision
                                                and gec_iv1.entity_id = gpm.entity_id
                                                and gec_iv1.id = gec_iv.id
                                            group by
                                                gec_iv1.master_id,
                                                gec_iv1.revision,
                                                gec_iv1.id
                                        ),
                                            0),
                                        2,
                                        'SERIOUS (F-LT)',
                                        1,
                                        'SERIOUS (NON-F-LT)',
                                        'NON-SERIOUS'
                                    )                                                                                     as incident_seriousness_d1
                                    ,  --AA Make it case level
                                    rec_lvl.incident_listedness_d,
                                        -- decode(nvl((
                                        --     SELECT
                                        --         MAX(
                                        --             CASE
                                        --                 WHEN gegk9i_i.g_k_9_i_2_r_listedness = '3'
                                        --                      OR gegk9i_i.g_k_9_i_2_r_listedness IS NULL THEN
                                        --                     1
                                        --                 WHEN gegk9i_i.g_k_9_i_2_r_listedness = '2' THEN
                                        --                     2
                                        --                 WHEN gegk9i_i.g_k_9_i_2_r_listedness = '1' THEN
                                        --                     0
                                        --             END
                                        --         )
                                        --     FROM
                                        --         halo.gom_e2br3_g_k_9_i gegk9i_i
                                        --     WHERE
                                        --             gegk9i_i.master_id = gpm.master_id
                                        --         AND gegk9i_i.revision = gpm.revision
                                        --         AND gegk9i_i.entity_id = gpm.entity_id
                                        --         and exists (
                                        --         select 1 from halo.gom_e2br3_g_k ggk
                                        --         where ggk.g_k_1 = 1
                                        --         and ggk.master_id = gegk9i_i.master_id
                                        --         and ggk.revision = gegk9i_i.revision
                                        --         and ggk.id = gegk9i_i.product_id
                                        --         and ggk.entity_id = gegk9i_i.entity_id)
                                        -- ),
                                        --            4),
                                        --        2,
                                        --        'UNLISTED',
                                        --        0,
                                        --        'LISTED',
                                        --        1,'UNKNOWN',
                                        --        null)                                                                        AS incident_listedness_d1,  -- AA Modified (refer HLP-15177)
                                    rec_lvl.incident_causality_assessment,                                                 -- AA Need to be hiden from UI as per HLP-15177
                                    case
                                        when upper(gec_iv.e_i_8) = 'TRUE' then
                                            'Yes'
                                        else
                                            'No'
                                    end                                                                                   as incident_event_medical_confirmation
                                    ,
                                    (
                                        select
                                            glv.lv_charval1
                                        from
                                            halo.gom_lv glv
                                        where
                                                glv.lv_charval2 = gec_iv.e_i_9
                                            and glv.lv_refid = 1
                                    )                                                                                     as incident_event_country_occurred
                                    ,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                c2r.c_2_r_3 = lk.lv_charval2
                                            and lk.lv_refid = 1
                                    )                                                                                     as incident_reporter_country
                                    ,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                c2r.c_2_r_4 = to_char(lk.lv_numval1)
                                            and lk.lv_refid = 507
                                    )                                                                                     as incident_reporter_qualification
                                    ,
                                    c2r.c_2_r_2_1                                                                         as incident_reporter_organisation
                                    ,
                                    decode(gec.hcpreported, 0, 'NO', 1, 'YES',
                                           2, 'NA', 3, 'UNKNOWN', null)                                                   as incident_reporter_hcp_reported
                                           ,
                                    case
                                        when c2r.c_2_r_1_2 is null
                                             or c2r.c_2_r_1_4 is null then
                                            ''
                                        else
                                            c2r.c_2_r_1_2
                                            || ' '
                                            || c2r.c_2_r_1_4
                                    end                                                                                   as reporter_name
                                    ,
                                    ge2b3d.d_1                                                                            as incident_patient_full_name
                                    ,
                                    ge2b3d.d_2_2a                                                                         as incident_patient_age
                                    ,
                                    (
                                        select
                                            lk.lv_charval2
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 516
                                            and to_char(lk.lv_charval1) = ge2b3d.d_2_2b
                                    )                                                                                     as incident_patient_age_unit
                                    ,
                                    (
                                        select
                                            case
                                                when gl.lv_refid = 501 then
                                                    gl.lv_charval2
                                                when gl.lv_refid = 511 then
                                                    gl.lv_charval1
                                            end
                                        from
                                            halo.gom_lv gl
                                        where
                                            gl.lv_refid in ( 501, 511 )
                                            and ( to_char(gl.lv_numval1) = ge2b3d.d_5
                                                  or gl.lv_charval1 = ge2b3d.d_5 )
                                    )                                                                                     as incident_patient_gender
                                    ,
                                    case
                                        when regexp_like ( ge2b3d.d_2_1,
                                                           '^[[:digit:]]+$' ) then
                                                case
                                                    when length(ge2b3d.d_2_1) = 8  then
                                                        to_char(to_date(ge2b3d.d_2_1, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                    when length(ge2b3d.d_2_1) = 14 then
                                                        to_char(to_date(ge2b3d.d_2_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                    when length(ge2b3d.d_2_1) = 6  then
                                                        to_char(to_date(ge2b3d.d_2_1, 'YYYYMM'), 'MON-YYYY')
                                                    when length(ge2b3d.d_2_1) = 4  then
                                                        to_char(to_date(ge2b3d.d_2_1, 'YYYY'), 'YYYY')
                                                    else
                                                        ge2b3d.d_2_1
                                                end
                                        else
                                            ge2b3d.d_2_1
                                    end                                                                                   as incident_patient_birth_date
                                    ,  --AA Modified
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 510
                                            and lk.lv_numval1 = ge2b3d.d_2_3
                                    )                                                                                     as incident_patient_age_group
                                    ,
                                    ge2b3d.d_1_1_4                                                                        as incident_patient_investigation_id
                                    ,
                                    kwrds.incident_patient_is_pregnant_flag                                               as incident_patient_is_prgnnt_flag
                                    ,
                                    case
                                        when regexp_like ( ge2b3d.d_9_1,
                                                           '^[[:digit:]]+$' ) then
                                                case
                                                    when length(ge2b3d.d_9_1) = 8  then
                                                        to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                    when length(ge2b3d.d_9_1) = 14 then
                                                        to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                    when length(ge2b3d.d_9_1) = 6  then
                                                        to_char(to_date(ge2b3d.d_9_1, 'YYYYMM'), 'MON-YYYY')
                                                    when length(ge2b3d.d_9_1) = 4  then
                                                        to_char(to_date(ge2b3d.d_9_1, 'YYYY'), 'YYYY')
                                                    else
                                                        ge2b3d.d_9_1
                                                end
                                        else
                                            ge2b3d.d_9_1
                                    end                                                                                   as incident_patient_death_date
                                    ,  --AA Modified
                                    (
                                        select
                                            lv_charval2
                                        from
                                            halo.gom_lv lk
                                        where
                                            lk.lv_refid in ( 502, 501 )
                                            and lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
                                    )                                                                                     as incident_patient_autopsy_flag
                                    ,
                                    rec_lvl.incident_patient_death_cause_reported_meddra_code_llt,
                                    rec_lvl.incident_patient_death_cause_determined_meddra_code_llt,
                                    ge2b3d.d_7_2                                                                          as incident_patient_medcial_history_description
                                    ,  -- AA need to be deleted as it is removed from specs
                                    rec_lvl.incident_patient_medical_history_meddra_code,
                                    rec_lvl.incident_patient_drug_history_reported_drug,
                                    ge23gk.id                                                                             as incident_product_id
                                    ,
                                    ge23gk.sort_order                                                                     as incident_product_sort_order
                                    ,
                                    ge23gk.g_k_2_2                                                                        as incident_drug_reported_name
                                    ,
                                    (
                                        select
                                            pi.product_name_variation_display
                                        from
                                                 halo.map_reported_term m
                                            join halo.mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                                        where
                                            m.map_reported_term_id = ge23gk.map_reported_term_id
                                    )                                                                                     as incident_drug_coded_name_mpid
                                    ,
                                    ge23gk.drug_name_override                                                             as incident_drug_coded_name
                                    ,
                                    wagkr.product_group_name,
                                    wagkr.incident_drug_substance_name,
                                    wagkr.incident_drug_substance_group_name,
                                    wagkr.incident_drug_substance_strength_value_d,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_numval1 = ge23gk.g_k_1
                                            and lk.lv_refid = 514
                                    )                                                                                     as incident_drug_role
                                    ,
                                    decode(
                                        upper(ge23gk.g_k_2_5),
                                        'FALSE',
                                        'NO',
                                        'TRUE',
                                        'YES'
                                    )                                                                                     as incident_drug_blinding_status
                                    ,
                                    ge23gk.g_k_3_1                                                                        as incident_drug_authorisation_id
                                    ,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                ge23gk.g_k_3_2 = lk.lv_charval2
                                            and lk.lv_refid = 1
                                    )                                                                                     as incident_drug_authorisation_country
                                    ,
                                    ge23gk.g_k_3_3                                                                        as incident_drug_authorisation_holder
                                    ,
                                    wagkr.aggr_g_k_4_r_9_1                                                                as incident_drug_pharm_form_description
                                    ,
                                    wagkr.aggr_dist_g_k_4_r_9_1                                                           as incident_drug_pharm_form_description_distinct
                                    ,
                                    wagkr.aggr_g_k_4_r_9_2b                                                               as incident_drug_pharm_form_term_id
                                    ,
                                    wagkr.aggr_dist_g_k_4_r_9_2b                                                          as inc_drug_phar_form_term_id_dist
                                    ,
                                    wagkr.drug_dosage_roa_code_id                                                         as incident_drug_dosage_roa_code_id
                                    ,
                                    wagkr.drug_dosage_roa_code_id_distinct                                                as incident_drug_dosage_roa_code_id_distinct
                                    ,
                                    wagkr.aggr_g_k_4_r_10_1                                                               as incident_drug_dosage_roa_text
                                    ,
                                    wagkr.aggr_dist_g_k_4_r_10_1                                                          as incident_drug_dosage_roa_text_distinct
                                    ,
                                    wagkr.aggr_incident_drug_dose_d                                                       as incident_drug_dose_d
                                    ,
                                    wagkr.aggr_incident_drug_dose_distinct_d                                              as incident_drug_dose_distinct_d
                                    ,
                                    wagkr.aggr_incident_drug_dose_interval_d                                              as incident_drug_dose_interval_d
                                    ,
                                    wagkr.aggr_incident_drug_dose_interval_distinct_d                                     as incident_drug_dose_interval_distinct_d
                                    ,
                                    wagkr.aggr_incident_drug_batch_num                                                    as incident_drug_batch_num
                                    ,
                                    wagkr.aggr_incident_drug_batch_num_distinct                                           as incident_drug_batch_num_distinct
                                    ,
                                    nvl(wagkr.aggr_incident_drug_dosage_admin_start_end_date_d, 'UNK')                    as incident_drug_dosage_admin_start_end_date_d
                                    ,
                                    nvl(wagkr.aggr_incident_drug_dosage_admin_start_end_date_distinct_d, 'UNK')           as incident_drug_dosage_admin_start_end_date_distinct_d
                                    ,
                                    nvl(wagkr.aggr_incident_drug_administration_frequency, 'UNK')                         as incident_drug_administration_frequency
                                    ,
                                    nvl(wagkr.aggr_incident_drug_administration_frequency_distinct, 'UNK')                as incident_drug_administration_frequency_distinct
                                    ,
                                    nvl(wagkr.aggr_incident_drug_administration_duration_d, 'UNK')                        as incident_drug_administration_duration_d
                                    ,
                                    nvl(wagkr.aggr_incident_drug_administration_duration_distinct_d, 'UNK')               as incident_drug_administration_duration_distinct_d
                                    ,
                                    wagkr.aggr_incident_drug_dose_description                                             as incident_drug_dose_description
                                    ,
                                    wagkr.aggr_incident_drug_dose_description_distinct                                    as incident_drug_dose_description_distinct
                                    ,
                                    (
                                        case
                                            when ge23gk.g_k_5b is not null then
                                                ge23gk.g_k_5a
                                                || ' '
                                                || ge23gk.g_k_5b
                                            else
                                                'UNK'
                                        end
                                    )                                                                                     as incident_drug_dose_cumulative_d
                                    ,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 515
                                            and lk.lv_numval1 = ge23gk.g_k_8
                                    )                                                                                     as incident_drug_action_taken
                                    ,
                                    wagkr.incident_drug_additional_info_code,
                                    wagkr.incident_drug_indication,
                                    wagkr.incident_drug_indication_meddra_code,
                                    rec_lvl.product_name_coded_conmed,
                                    rec_lvl.product_name_coded_interacting,
                                    gec_iv.sort_order                                                                     as incident_event_sort_order
                                    ,
                                    gec_iv.id                                                                             as incident_event_id
                                    ,
                                    gec_iv.e_i_1_2                                                                        as incident_event_as_reported
                                    ,
                                    (
                                        select
                                            mst.soc_name
                                        from
                                            halo.meddra_soc_term mst
                                        where
                                                mst.soc_code = gec_iv.e_i_2_1b_soc_code
                                            and mst.meddra_version = gec_iv.e_i_2_1a
                                            and mst.language_code = 'EN'
                                    )                                                                                     as incident_event_meddra_soc_d
                                    ,
                                        /*(
                                            SELECT
                                                mf.hlt_name
                                            FROM
                                                halo.meddra_full mf
                                            WHERE
                                                mf.language_code = 'EN'
                                                AND mf.hlt_code = gec_iv.e_i_2_1b_hlt_code
                                                AND gec_iv.entity_id = gpm.entity_id
                                                AND ROWNUM <= 1
                                        )*/
                                    (
                                        select
                                            mhlgt.hlgt_name
                                        from
                                            halo.meddra_hlgt_pref_term mhlgt
                                        where
                                                mhlgt.language_code = 'EN'
                                            and mhlgt.hlgt_code = gec_iv.e_i_2_1b_hlgt_code
                                            and mhlgt.meddra_version = gec_iv.e_i_2_1a
                                    )                                                                                     as incident_event_meddra_hlgt_d
                                    ,  -- AA Used new table MEDDRA_HLGT_PREF_TERM for getting HLGT name
                                        /*
                                            SELECT
                                                mf.hlt_name
                                            FROM
                                                halo.meddra_full mf
                                            WHERE
                                                    mf.language_code = 'EN'
                                                AND mf.hlt_code = gec_iv.e_i_2_1b_hlt_code
                                                AND gec_iv.entity_id = gpm.entity_id
                                                AND ROWNUM <= 1
                                        )*/
                                    (
                                        select
                                            mhlt.hlt_name
                                        from
                                            halo.meddra_hlt_pref_term mhlt
                                        where
                                                mhlt.language_code = 'EN'
                                            and mhlt.hlt_code = gec_iv.e_i_2_1b_hlt_code
                                            and mhlt.meddra_version = gec_iv.e_i_2_1a
                                    )                                                                                     as incident_event_meddra_hlt_d
                                    ,  -- AA Used new table MEDDRA_HLT_PREF_TERM for getting HLT name
                                    (
                                        select
                                            mpt.pt_name
                                        from
                                            halo.meddra_pref_term mpt
                                        where
                                                mpt.pt_code = gec_iv.e_i_2_1b_pt_code
                                            and mpt.meddra_version = gec_iv.e_i_2_1a
                                            and mpt.language_code = 'EN'
                                    )                                                                                     as incident_event_meddra_pt_d
                                    ,
                                    mllt.llt_name                                                                         as incident_event_meddra_llt_d
                                    ,  --HLP-15167
                                    (
                                        case
                                            when upper(e_i_3_2a) = 'TRUE'
                                                 or upper(e_i_3_2b) = 'TRUE'
                                                 or upper(e_i_3_2c) = 'TRUE'
                                                 or upper(e_i_3_2d) = 'TRUE'
                                                 or upper(e_i_3_2e) = 'TRUE'
                                                 or upper(e_i_3_2f) = 'TRUE' then
                                                'Y'
                                            else
                                                'N'
                                        end
                                    )                                                                                     as incident_event_seriousness_d
                                    ,   --HLP-15167
                                    decode(
                                        upper(gec_iv.e_i_3_2a),
                                        'TRUE',
                                        'Y',
                                        'N'
                                    )                                                                                     as incident_event_seriousness_fatal
                                    ,
                                    decode(
                                        upper(gec_iv.e_i_3_2b),
                                        'TRUE',
                                        'Y',
                                        'N'
                                    )                                                                                     as incident_event_seriousness_life_threatening
                                    ,
                                    decode(
                                        upper(gec_iv.e_i_3_2c),
                                        'TRUE',
                                        'Y',
                                        'N'
                                    )                                                                                     as incident_event_seriousness_hospitalisation
                                    ,
                                    decode(
                                        upper(gec_iv.e_i_3_2d),
                                        'TRUE',
                                        'Y',
                                        'N'
                                    )                                                                                     as incident_event_seriousness_disabling
                                    ,
                                    decode(
                                        upper(gec_iv.e_i_3_2e),
                                        'TRUE',
                                        'Y',
                                        'N'
                                    )                                                                                     as incident_event_seriousness_congential_anomaly
                                    ,
                                    decode(
                                        upper(gec_iv.e_i_3_2f),
                                        'TRUE',
                                        'Y',
                                        'N'
                                    )                                                                                     as incident_event_seriousness_medically_important
                                    ,
                                    (
                                        select
                                            gl.lv_charval1
                                        from
                                            halo.gom_lv gl
                                        where
                                                gl.lv_numval1 = gec_iv.e_i_7
                                            and gl.lv_refid = 519
                                    )                                                                                     as incident_event_outcome
                                    ,
                                    case
                                        when regexp_like ( gec_iv.e_i_4,
                                                           '^[[:digit:]]+$' ) then
                                                case
                                                    when length(gec_iv.e_i_4) = 8  then
                                                        to_char(to_date(gec_iv.e_i_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                    when length(gec_iv.e_i_4) = 14 then
                                                        to_char(to_date(gec_iv.e_i_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                    when length(gec_iv.e_i_4) = 6  then
                                                        to_char(to_date(gec_iv.e_i_4, 'YYYYMM'), 'MON-YYYY')
                                                    when length(gec_iv.e_i_4) = 4  then
                                                        to_char(to_date(gec_iv.e_i_4, 'YYYY'), 'YYYY')
                                                    else
                                                        gec_iv.e_i_4
                                                end
                                        else
                                            gec_iv.e_i_4
                                    end                                                                                   as incident_event_start_date
                                    ,  --AA Modified
                                    case
                                        when regexp_like ( gec_iv.e_i_5,
                                                           '^[[:digit:]]+$' ) then
                                                case
                                                    when length(gec_iv.e_i_5) = 8  then
                                                        to_char(to_date(gec_iv.e_i_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                    when length(gec_iv.e_i_5) = 14 then
                                                        to_char(to_date(gec_iv.e_i_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                    when length(gec_iv.e_i_5) = 6  then
                                                        to_char(to_date(gec_iv.e_i_5, 'YYYYMM'), 'MON-YYYY')
                                                    when length(gec_iv.e_i_5) = 4  then
                                                        to_char(to_date(gec_iv.e_i_5, 'YYYY'), 'YYYY')
                                                    else
                                                        gec_iv.e_i_5
                                                end
                                        else
                                            gec_iv.e_i_5
                                    end                                                                                   as incident_event_stop_date
                                    , --AA Modified
                                    gec_iv.e_i_intensity                                                                  as incident_event_intensity
                                    ,
                                    cte_gk9i.incident_drug_event_assessment_result_determined_d,
                                    cte_gk9i.incident_drug_event_assessment_result_reported_d,
                                    cte_gk9i.incident_drug_event_assessment_result_worsecase_d,
                                    cte_gk9i.incident_drug_event_listedness_primary,
                                    (
                                        select
                                            listagg(gl.datasheet_name
                                                    || ': '
                                                    || mllt.llt_name
                                                    || ' = '
                                                    || glv.lv_charval1, '; ' on overflow truncate '...' without count) within group       --change as per v5.0
                                                    (
                                            order by
                                                gl.master_id
                                            )
                                        from
                                                 halo.gom_event_listedness gl
                                            join gom_lv glv on glv.lv_numval1 = gl.assessment
                                                               and glv.lv_refid = 520             --HLP-15167
                                        where
                                                gl.master_id = gpm.master_id
                                            and gl.revision = gpm.revision
                                            and gl.product_id = ge23gk.id
                                            and gl.event_id = gec_iv.id
                                            and gl.entity_id = gpm.entity_id
                                    )                                                                                     as incident_drug_event_assessment_datasheet_d
                                    ,
                                    cte_gk9i.incident_drug_event_start_time_interval_d,
                                    cte_gk9i.incident_drug_event_end_time_interval_d,
                                    cte_gk9i.incident_drug_event_recur,
                                    case
                                        when gec_iv.e_i_6b is not null then
                                            gec_iv.e_i_6a
                                            || ' '
                                            || gec_iv.e_i_6b
                                        else
                                            'Unk'
                                    end                                                                                   as incident_event_duration
                                    ,
                                    cte_gk9i.incident_drug_event_dechallenge,
                                    cte_gk9i.incident_drug_event_rechallenge,
                                    geh.h_1                                                                               as incident_narrative
                                    , --clob field
                                    geh.h_4                                                                               as incident_sender_comments
                                    , -- clob field
                                    kwrds.keyword,
                                    kwrds.keyword_classification,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv glv
                                        where
                                                glv.lv_numval1 = gpm.master_type
                                            and glv.lv_refid = 10
                                    )                                                                                     as report_type
                                    ,
                                    rec_lvl.incident_case_identifier_d,
                                    (
                                        select
                                            listagg((
                                                select
                                                    lv_charval1
                                                from
                                                    halo.gom_lv lv
                                                where
                                                        lv.lv_refid = 115259
                                                    and lv_numval2 = gea.adjudication_scale
                                            )
                                                    || ' - '
                                                    || gea.grade
                                                    || ' - '
                                                    || gea.event_adjudication_result, '; ' on overflow truncate '...' without count) within
                                                    group(
                                            order by
                                                gea.event_pt
                                            )
                                        from
                                            halo.gom_event_adjudication gea
                                        where
                                                gpm.master_id = gea.master_id
                                            and gpm.revision = gea.revision
                                            and gpm.entity_id = gea.entity_id
                                            and ( gea.event_pt = gec_iv.e_i_2_1b_pt_code
                                                  or gea.event_pt is null ) --HLP-15363
                                    )                                                                                     as incident_event_adjudication_result_d
                                    ,
--                                       ge23gk.WHODRUG_ID 
                                    twd.whodrug_code                                                                      as incident_drug_whodd_code
                                    ,
                                    twd.whodrug_name                                                                      as incident_drug_whodd_name
                                    ,
                                    twd.whodrug_type                                                                      as incident_drug_whodd_prodtype
                                    ,
                                    tad.atc_code,
                                    tad.atc_text                                                                          as atc_name
                                from
                                         halo.gom_process_master gpm
                                    join halo.gom_e2br3_c                         gec on gec.master_id = gpm.master_id
                                                                 and gpm.revision = gec.revision
                                                                 and gpm.entity_id = gec.entity_id  -- AA Modified
                                    join halo.gom_e2br3_g_k                       ge23gk on gpm.master_id = ge23gk.master_id
                                                                      and gpm.revision = ge23gk.revision
                                                                      and gpm.entity_id = ge23gk.entity_id
                                    join halo.gom_e2br3_e                         gec_iv on gec_iv.master_id = gpm.master_id
                                                                    and gec_iv.revision = gpm.revision
                                                                    and gpm.entity_id = gec_iv.entity_id
                                    join temp_icsr_rec_lvl_agg_rep_load           rec_lvl on gpm.master_id = rec_lvl.master_id
                                                                                   and gpm.revision = rec_lvl.revision
                                                                                   and gpm.entity_id = rec_lvl.entity_id
                                    left join halo.meddra_low_level_term               mllt on mllt.llt_code = gec_iv.e_i_2_1b
                                                                                 and mllt.meddra_version = gec_iv.e_i_2_1a
                                                                                 and mllt.language_code = 'EN'                   -- HLP-15167
                                    left join halo.gom_e2br3_d                         ge2b3d on gpm.master_id = ge2b3d.master_id
                                                                         and gpm.revision = ge2b3d.revision
                                                                         and gpm.entity_id = ge2b3d.entity_id
                                    left join halo.gom_wf                              gwf on gwf.wf_id = gpm.master_wf_id    --AA Added join
                                    left join (
                                        select
                                            entity_id,
                                            master_id,
                                            revision,
                                            c_2_r_1_2,
                                            c_2_r_1_4,
                                            c_2_r_2_1,
                                            c_2_r_3,
                                            c_2_r_4
                                        from
                                            halo.gom_e2br3_c_2_r c2r
                                        where
                                                c2r.master_id = v_master_list(indx).master_id
                                            and c2r.revision = v_master_list(indx).revision
                                            and c2r.entity_id = p_entity_id
                                            and nvl(c2r.c_2_r_5, 0) = 1
                                            and rownum = 1
                                    )                                        c2r on gpm.master_id = c2r.master_id
                                             and gpm.revision = c2r.revision
                                             and gpm.entity_id = c2r.entity_id
                                    left join halo.gom_e2br3_h                         geh on gpm.master_id = geh.master_id
                                                                      and gpm.revision = geh.revision
                                                                      and gpm.entity_id = geh.entity_id
                                    left join temp_icsr_prod_evnt_g_k_9_i_agg_rep_load cte_gk9i on cte_gk9i.master_id = gpm.master_id
                                                                                                   and cte_gk9i.revision = gpm.revision
                                                                                                   and cte_gk9i.product_id = ge23gk.id
                                                                                                   and cte_gk9i.event_id = gec_iv.id
                                                                                                   and gpm.entity_id = cte_gk9i.entity_id
                                    left join temp_icsr_keyword_agg_rep_load           kwrds on kwrds.master_id = gpm.master_id
                                                                                      and gpm.entity_id = kwrds.entity_id
                                    left join temp_icsr_prod_g_k_r_agg_rep_load        wagkr on wagkr.master_id = ge23gk.master_id
                                                                                         and wagkr.revision = ge23gk.revision
                                                                                         and wagkr.product_id = ge23gk.id
                                                                                         and gpm.entity_id = wagkr.entity_id
                                    left join halo.temp_icsr_whodd_data_agg_rep_load   twd on gpm.master_id = twd.master_id
                                                                                            and gpm.revision = twd.revision
                                                                                            and gpm.entity_id = twd.entity_id
                                                                                            and ge23gk.id = twd.id
                                    left join halo.temp_icsr_atc_data_agg_rep_load     tad on tad.map_reported_term_id = ge23gk.map_reported_term_id 
--                                                                    AND TAD.WHODRUG_VERSION = ge23gk.WHODRUG_VERSION
                                                                                          and tad.entity_id = ge23gk.entity_id
                                                                                          and tad.whodd_c_version_id is not null
                                    left join halo.gom_lv                              glv1 on glv1.lv_refid = 503
                                                                  and glv1.lv_numval1 = gec.c_1_8_2    -- AA Added
                                    left join halo.gom_lv                              glv2 on glv2.lv_refid = 505
                                                                  and glv2.lv_numval1 = gec.c_3_1      -- AA Added
                                    left join halo.gom_lv                              glv3 on glv3.lv_refid = 504
                                                                  and glv3.lv_numval1 = gec.c_1_11_1   -- AA Added
                                    left join halo.gom_lv                              glv4 on glv4.lv_refid = 500
                                                                  and glv4.lv_numval1 = gec.c_1_3      -- AA Added
                                    left join halo.gom_lv                              glv5 on glv5.lv_refid = 506
                                                                  and glv5.lv_numval1 = gec.c_5_4      -- AA Added
                                    left join halo.gom_lv                              glv6 on glv6.lv_refid = 102573
                                                                  and glv6.lv_numval1 = gec.study_arm   -- AA Added
                                where
                                        gpm.master_coreprocess = 1
                                    and gpm.master_id = v_master_list(indx).master_id
                                    and gpm.revision = v_master_list(indx).revision
                                    and gpm.entity_id = p_entity_id
--                                      
                            ) a
                    ) src on ( src.incident_master_id = tgt.incident_master_id
                               and src.record_revision = tgt.record_revision
                               and src.incident_product_id = tgt.incident_product_id
                               and src.incident_event_id = tgt.incident_event_id
                               and src.entity_id = tgt.entity_id )
                    when matched then update
                    set

--tgt.INCIDENT_MASTER_ID                = src.INCIDENT_MASTER_ID                  ,
                     tgt.master_orgentity_id = src.master_orgentity_id,
                        tgt.case_intake_id = src.case_intake_id,
--tgt.RECORD_REVISION                   = src.RECORD_REVISION                     ,
                        tgt.workflow = src.workflow,
                        tgt.incident_sender_firstsender = src.incident_sender_firstsender,
                        tgt.incident_sender_type = src.incident_sender_type,
                        tgt.incident_sender_organisation = src.incident_sender_organisation,
                        tgt.revision_complete = src.revision_complete,
                        tgt.latest_completed_revision = src.latest_completed_revision,
                        tgt.latest_revision = src.latest_revision,
                        tgt.current_workflow_state = src.current_workflow_state,
                        tgt.assigned_user = src.assigned_user,
                        tgt.workflow_due_date = src.workflow_due_date,
                        tgt.workflow_completion_date = src.workflow_completion_date,
                        tgt.incident_wf_task_due_date = src.incident_wf_task_due_date,
                        tgt.incident_last_modified_date = src.incident_last_modified_date,
                        tgt.record_revision_deactivated = src.record_revision_deactivated,
                        tgt.incident_sender_nullification = src.incident_sender_nullification,
                        tgt.incident_sender_nullification_reason = src.incident_sender_nullification_reason,
                        tgt.incident_priority = src.incident_priority,
                        tgt.incident_sender_unique_report_id = src.incident_sender_unique_report_id,
                        tgt.incident_nonvalid_flag = src.incident_nonvalid_flag,
                        tgt.incident_companysource_number = src.incident_companysource_number,
                        tgt.incident_sender_wwucid = src.incident_sender_wwucid,
                        tgt.incident_report_type = src.incident_report_type,
                        tgt.incident_latest_receipt_date = src.incident_latest_receipt_date,
                        tgt.incident_first_receipt_date = src.incident_first_receipt_date,
                        tgt.record_createtime = src.record_createtime,
                        tgt.incident_record_created_by_user = src.incident_record_created_by_user,
                        tgt.last_task_completed_user = src.last_task_completed_user,
                        tgt.affiliate_incident_creation_date_d = src.affiliate_incident_creation_date_d,
                        tgt.incident_study_type = src.incident_study_type,
                        tgt.incident_study_number = src.incident_study_number,
                        tgt.incident_study_reg_number_d = src.incident_study_reg_number_d,
                        tgt.incident_study_arm = src.incident_study_arm,
                        tgt.incident_seriousness = src.incident_seriousness,
                        tgt.incident__seriousness_fatal_life_threatening_d = src.incident__seriousness_fatal_life_threatening_d,
                        tgt.incident_seriousness_d1 = src.incident_seriousness_d1,
                        tgt.incident_listedness_d = src.incident_listedness_d,
                        tgt.incident_causality_assessment = src.incident_causality_assessment,
                        tgt.incident_event_medical_confirmation = src.incident_event_medical_confirmation,
                        tgt.incident_event_country_occurred = src.incident_event_country_occurred,
                        tgt.incident_reporter_country = src.incident_reporter_country,
                        tgt.incident_reporter_qualification = src.incident_reporter_qualification,
                        tgt.incident_reporter_organisation = src.incident_reporter_organisation,
                        tgt.incident_reporter_hcp_reported = src.incident_reporter_hcp_reported,
                        tgt.reporter_name = src.reporter_name,
                        tgt.incident_patient_full_name = src.incident_patient_full_name,
                        tgt.incident_patient_age = src.incident_patient_age,
                        tgt.incident_patient_age_unit = src.incident_patient_age_unit,
                        tgt.incident_patient_gender = src.incident_patient_gender,
                        tgt.incident_patient_birth_date = src.incident_patient_birth_date,
                        tgt.incident_patient_age_group = src.incident_patient_age_group,
                        tgt.incident_patient_investigation_id = src.incident_patient_investigation_id,
                        tgt.incident_patient_is_pregnant_flag = src.incident_patient_is_pregnant_flag,
                        tgt.incident_patient_death_date = src.incident_patient_death_date,
                        tgt.incident_patient_autopsy_flag = src.incident_patient_autopsy_flag,
                        tgt.incident_patient_death_cause_reported_meddra_code_llt = src.incident_patient_death_cause_reported_meddra_code_llt
                        ,
                        tgt.incident_patient_death_cause_determined_meddra_code_llt = src.incident_patient_death_cause_determined_meddra_code_llt
                        ,
                        tgt.incident_patient_medcial_history_description = src.incident_patient_medcial_history_description,
                        tgt.incident_patient_medical_history_meddra_code = src.incident_patient_medical_history_meddra_code,
                        tgt.incident_patient_drug_history_reported_drug = src.incident_patient_drug_history_reported_drug,
--tgt.INCIDENT_PRODUCT_ID               = src.INCIDENT_PRODUCT_ID                 ,
                        tgt.incident_product_sort_order = src.incident_product_sort_order,
                        tgt.incident_drug_reported_name = src.incident_drug_reported_name,
                        tgt.incident_drug_coded_name_mpid = src.incident_drug_coded_name_mpid,
                        tgt.incident_drug_coded_name = src.incident_drug_coded_name,
                        tgt.product_group_name = src.product_group_name,
                        tgt.incident_drug_substance_name = src.incident_drug_substance_name,
                        tgt.incident_drug_substance_group_name = src.incident_drug_substance_group_name,
                        tgt.incident_drug_substance_strength_value_d = src.incident_drug_substance_strength_value_d,
                        tgt.incident_drug_role = src.incident_drug_role,
                        tgt.incident_drug_blinding_status = src.incident_drug_blinding_status,
                        tgt.incident_drug_authorisation_id = src.incident_drug_authorisation_id,
                        tgt.incident_drug_authorisation_country = src.incident_drug_authorisation_country,
                        tgt.incident_drug_authorisation_holder = src.incident_drug_authorisation_holder,
                        tgt.incident_drug_pharm_form_description = src.incident_drug_pharm_form_description,
                        tgt.incident_drug_pharm_form_description_distinct = src.incident_drug_pharm_form_description_distinct,
                        tgt.incident_drug_pharm_form_term_id = src.incident_drug_pharm_form_term_id,
                        tgt.incident_drug_pharm_form_term_id_distinct = src.incident_drug_pharm_form_term_id_distinct,
                        tgt.incident_drug_dosage_roa_code_id = src.incident_drug_dosage_roa_code_id,
                        tgt.incident_drug_dosage_roa_code_id_distinct = src.incident_drug_dosage_roa_code_id_distinct,
                        tgt.incident_drug_dosage_roa_text = src.incident_drug_dosage_roa_text,
                        tgt.incident_drug_dosage_roa_text_distinct = src.incident_drug_dosage_roa_text_distinct,
                        tgt.incident_drug_dose_d = src.incident_drug_dose_d,
                        tgt.incident_drug_dose_distinct_d = src.incident_drug_dose_distinct_d,
                        tgt.incident_drug_dose_interval_d = src.incident_drug_dose_interval_d,
                        tgt.incident_drug_dose_interval_distinct_d = src.incident_drug_dose_interval_distinct_d,
                        tgt.incident_drug_batch_num = src.incident_drug_batch_num,
                        tgt.incident_drug_batch_num_distinct = src.incident_drug_batch_num_distinct,
                        tgt.incident_drug_dosage_admin_start_end_date_d = src.incident_drug_dosage_admin_start_end_date_d,
                        tgt.incident_drug_dosage_admin_start_end_date_distinct_d = src.incident_drug_dosage_admin_start_end_date_distinct_d
                        ,
                        tgt.incident_drug_administration_frequency = src.incident_drug_administration_frequency,
                        tgt.incident_drug_administration_frequency_distinct = src.incident_drug_administration_frequency_distinct,
                        tgt.incident_drug_administration_duration_d = src.incident_drug_administration_duration_d,
                        tgt.incident_drug_administration_duration_distinct_d = src.incident_drug_administration_duration_distinct_d,
                        tgt.incident_drug_dose_description = src.incident_drug_dose_description,
                        tgt.incident_drug_dose_description_distinct = src.incident_drug_dose_description_distinct,
                        tgt.incident_drug_dose_cumulative_d = src.incident_drug_dose_cumulative_d,
                        tgt.incident_drug_action_taken = src.incident_drug_action_taken,
                        tgt.incident_drug_additional_info_code = src.incident_drug_additional_info_code,
                        tgt.incident_drug_indication = src.incident_drug_indication,
                        tgt.incident_drug_indication_meddra_code = src.incident_drug_indication_meddra_code,
                        tgt.product_name_coded_conmed = src.product_name_coded_conmed,
                        tgt.product_name_coded_interacting = src.product_name_coded_interacting,
                        tgt.incident_event_sort_order = src.incident_event_sort_order,
--tgt.INCIDENT_EVENT_ID                 = src.INCIDENT_EVENT_ID                   ,
                        tgt.incident_event_as_reported = src.incident_event_as_reported,
                        tgt.incident_event_meddra_soc_d = src.incident_event_meddra_soc_d,
                        tgt.incident_event_meddra_hlgt_d = src.incident_event_meddra_hlgt_d,
                        tgt.incident_event_meddra_hlt_d = src.incident_event_meddra_hlt_d,
                        tgt.incident_event_meddra_pt_d = src.incident_event_meddra_pt_d,
                        tgt.incident_event_meddra_llt_d = src.incident_event_meddra_llt_d,
                        tgt.incident_event_seriousness_d = src.incident_event_seriousness_d,
                        tgt.incident_event_seriousness_fatal = src.incident_event_seriousness_fatal,
                        tgt.incident_event_seriousness_life_threatening = src.incident_event_seriousness_life_threatening,
                        tgt.incident_event_seriousness_hospitalisation = src.incident_event_seriousness_hospitalisation,
                        tgt.incident_event_seriousness_disabling = src.incident_event_seriousness_disabling,
                        tgt.incident_event_seriousness_congential_anomaly = src.incident_event_seriousness_congential_anomaly,
                        tgt.incident_event_seriousness_medically_important = src.incident_event_seriousness_medically_important,
                        tgt.incident_event_outcome = src.incident_event_outcome,
                        tgt.incident_event_start_date = src.incident_event_start_date,
                        tgt.incident_event_stop_date = src.incident_event_stop_date,
                        tgt.incident_event_intensity = src.incident_event_intensity,
                        tgt.incident_drug_event_assessment_result_determined_d = src.incident_drug_event_assessment_result_determined_d
                        ,
                        tgt.incident_drug_event_assessment_result_reported_d = src.incident_drug_event_assessment_result_reported_d,
                        tgt.incident_drug_event_assessment_result_worsecase_d = src.incident_drug_event_assessment_result_worsecase_d
                        ,
                        tgt.incident_drug_event_listedness_primary = src.incident_drug_event_listedness_primary,
                        tgt.incident_drug_event_assessment_datasheet_d = src.incident_drug_event_assessment_datasheet_d,
                        tgt.susar_d = src.susar_d,
                        tgt.incident_drug_event_start_time_interval_d = src.incident_drug_event_start_time_interval_d,
                        tgt.incident_drug_event_end_time_interval_d = src.incident_drug_event_end_time_interval_d,
                        tgt.incident_drug_event_recur = src.incident_drug_event_recur,
                        tgt.incident_event_duration = src.incident_event_duration,
                        tgt.incident_drug_event_dechallenge = src.incident_drug_event_dechallenge,
                        tgt.incident_drug_event_rechallenge = src.incident_drug_event_rechallenge,
                        tgt.incident_narrative = src.incident_narrative,
                        tgt.incident_sender_comments = src.incident_sender_comments,
                        tgt.keyword = src.keyword,
                        tgt.keyword_classification = src.keyword_classification,
                        tgt.report_type = src.report_type,
                        tgt.incident_case_identifier_d = src.incident_case_identifier_d,
                        tgt.incident_event_adjudication_result_d = src.incident_event_adjudication_result_d,
                        tgt.incident_drug_whodd_code = src.incident_drug_whodd_code,
                        tgt.incident_drug_whodd_name = src.incident_drug_whodd_name,
                        tgt.incident_drug_whodd_prodtype = src.incident_drug_whodd_prodtype,
                        tgt.incident_drug_whodd_atc_code = src.atc_code,
                        tgt.incident_drug_whodd_atc_name = src.atc_name
--tgt.ENTITY_ID                         = src.ENTITY_ID
                    --WHERE
                        --SRC.LAST_MODIFY_DT <> TGT.LAST_MODIFY_DT
                    when not matched then
                    insert (
                        tgt.incident_master_id,
                        tgt.master_orgentity_id,
                        tgt.case_intake_id,
                        tgt.record_revision,
                        tgt.workflow,
                        tgt.incident_sender_firstsender,
                        tgt.incident_sender_type,
                        tgt.incident_sender_organisation,
                        tgt.revision_complete,
                        tgt.latest_completed_revision,
                        tgt.latest_revision,
                        tgt.current_workflow_state,
                        tgt.assigned_user,
                        tgt.workflow_due_date,
                        tgt.workflow_completion_date,
                        tgt.incident_wf_task_due_date,
                        tgt.incident_last_modified_date,
                        tgt.record_revision_deactivated,
                        tgt.incident_sender_nullification,
                        tgt.incident_sender_nullification_reason,
                        tgt.incident_priority,
                        tgt.incident_sender_unique_report_id,
                        tgt.incident_nonvalid_flag,
                        tgt.incident_companysource_number,
                        tgt.incident_sender_wwucid,
                        tgt.incident_report_type,
                        tgt.incident_latest_receipt_date,
                        tgt.incident_first_receipt_date,
                        tgt.record_createtime,
                        tgt.incident_record_created_by_user,
                        tgt.last_task_completed_user,
                        tgt.affiliate_incident_creation_date_d,
                        tgt.incident_study_type,
                        tgt.incident_study_number,
                        tgt.incident_study_reg_number_d,
                        tgt.incident_study_arm,
                        tgt.incident_seriousness,
                        tgt.incident__seriousness_fatal_life_threatening_d,
                        tgt.incident_seriousness_d1,
                        tgt.incident_listedness_d,
                        tgt.incident_causality_assessment,
                        tgt.incident_event_medical_confirmation,
                        tgt.incident_event_country_occurred,
                        tgt.incident_reporter_country,
                        tgt.incident_reporter_qualification,
                        tgt.incident_reporter_organisation,
                        tgt.incident_reporter_hcp_reported,
                        tgt.reporter_name,
                        tgt.incident_patient_full_name,
                        tgt.incident_patient_age,
                        tgt.incident_patient_age_unit,
                        tgt.incident_patient_gender,
                        tgt.incident_patient_birth_date,
                        tgt.incident_patient_age_group,
                        tgt.incident_patient_investigation_id,
                        tgt.incident_patient_is_pregnant_flag,
                        tgt.incident_patient_death_date,
                        tgt.incident_patient_autopsy_flag,
                        tgt.incident_patient_death_cause_reported_meddra_code_llt,
                        tgt.incident_patient_death_cause_determined_meddra_code_llt,
                        tgt.incident_patient_medcial_history_description,
                        tgt.incident_patient_medical_history_meddra_code,
                        tgt.incident_patient_drug_history_reported_drug,
                        tgt.incident_product_id,
                        tgt.incident_product_sort_order,
                        tgt.incident_drug_reported_name,
                        tgt.incident_drug_coded_name_mpid,
                        tgt.incident_drug_coded_name,
                        tgt.product_group_name,
                        tgt.incident_drug_substance_name,
                        tgt.incident_drug_substance_group_name,
                        tgt.incident_drug_substance_strength_value_d,
                        tgt.incident_drug_role,
                        tgt.incident_drug_blinding_status,
                        tgt.incident_drug_authorisation_id,
                        tgt.incident_drug_authorisation_country,
                        tgt.incident_drug_authorisation_holder,
                        tgt.incident_drug_pharm_form_description,
                        tgt.incident_drug_pharm_form_description_distinct,
                        tgt.incident_drug_pharm_form_term_id,
                        tgt.incident_drug_pharm_form_term_id_distinct,
                        tgt.incident_drug_dosage_roa_code_id,
                        tgt.incident_drug_dosage_roa_code_id_distinct,
                        tgt.incident_drug_dosage_roa_text,
                        tgt.incident_drug_dosage_roa_text_distinct,
                        tgt.incident_drug_dose_d,
                        tgt.incident_drug_dose_distinct_d,
                        tgt.incident_drug_dose_interval_d,
                        tgt.incident_drug_dose_interval_distinct_d,
                        tgt.incident_drug_batch_num,
                        tgt.incident_drug_batch_num_distinct,
                        tgt.incident_drug_dosage_admin_start_end_date_d,
                        tgt.incident_drug_dosage_admin_start_end_date_distinct_d,
                        tgt.incident_drug_administration_frequency,
                        tgt.incident_drug_administration_frequency_distinct,
                        tgt.incident_drug_administration_duration_d,
                        tgt.incident_drug_administration_duration_distinct_d,
                        tgt.incident_drug_dose_description,
                        tgt.incident_drug_dose_description_distinct,
                        tgt.incident_drug_dose_cumulative_d,
                        tgt.incident_drug_action_taken,
                        tgt.incident_drug_additional_info_code,
                        tgt.incident_drug_indication,
                        tgt.incident_drug_indication_meddra_code,
                        tgt.product_name_coded_conmed,
                        tgt.product_name_coded_interacting,
                        tgt.incident_event_sort_order,
                        tgt.incident_event_id,
                        tgt.incident_event_as_reported,
                        tgt.incident_event_meddra_soc_d,
                        tgt.incident_event_meddra_hlgt_d,
                        tgt.incident_event_meddra_hlt_d,
                        tgt.incident_event_meddra_pt_d,
                        tgt.incident_event_meddra_llt_d,
                        tgt.incident_event_seriousness_d,
                        tgt.incident_event_seriousness_fatal,
                        tgt.incident_event_seriousness_life_threatening,
                        tgt.incident_event_seriousness_hospitalisation,
                        tgt.incident_event_seriousness_disabling,
                        tgt.incident_event_seriousness_congential_anomaly,
                        tgt.incident_event_seriousness_medically_important,
                        tgt.incident_event_outcome,
                        tgt.incident_event_start_date,
                        tgt.incident_event_stop_date,
                        tgt.incident_event_intensity,
                        tgt.incident_drug_event_assessment_result_determined_d,
                        tgt.incident_drug_event_assessment_result_reported_d,
                        tgt.incident_drug_event_assessment_result_worsecase_d,
                        tgt.incident_drug_event_listedness_primary,
                        tgt.incident_drug_event_assessment_datasheet_d,
                        tgt.susar_d,
                        tgt.incident_drug_event_start_time_interval_d,
                        tgt.incident_drug_event_end_time_interval_d,
                        tgt.incident_drug_event_recur,
                        tgt.incident_event_duration,
                        tgt.incident_drug_event_dechallenge,
                        tgt.incident_drug_event_rechallenge,
                        tgt.incident_narrative,
                        tgt.incident_sender_comments,
                        tgt.keyword,
                        tgt.keyword_classification,
                        tgt.report_type,
                        tgt.incident_case_identifier_d,
                        tgt.incident_event_adjudication_result_d,
                        tgt.entity_id,
                        tgt.incident_drug_whodd_code,
                        tgt.incident_drug_whodd_name,
                        tgt.incident_drug_whodd_prodtype,
                        tgt.incident_drug_whodd_atc_code,
                        tgt.incident_drug_whodd_atc_name )
                    values
                        ( src.incident_master_id,
                          src.master_orgentity_id,
                          src.case_intake_id,
                          src.record_revision,
                          src.workflow,
                          src.incident_sender_firstsender,
                          src.incident_sender_type,
                          src.incident_sender_organisation,
                          src.revision_complete,
                          src.latest_completed_revision,
                          src.latest_revision,
                          src.current_workflow_state,
                          src.assigned_user,
                          src.workflow_due_date,
                          src.workflow_completion_date,
                          src.incident_wf_task_due_date,
                          src.incident_last_modified_date,
                          src.record_revision_deactivated,
                          src.incident_sender_nullification,
                          src.incident_sender_nullification_reason,
                          src.incident_priority,
                          src.incident_sender_unique_report_id,
                          src.incident_nonvalid_flag,
                          src.incident_companysource_number,
                          src.incident_sender_wwucid,
                          src.incident_report_type,
                          src.incident_latest_receipt_date,
                          src.incident_first_receipt_date,
                          src.record_createtime,
                          src.incident_record_created_by_user,
                          src.last_task_completed_user,
                          src.affiliate_incident_creation_date_d,
                          src.incident_study_type,
                          src.incident_study_number,
                          src.incident_study_reg_number_d,
                          src.incident_study_arm,
                          src.incident_seriousness,
                          src.incident__seriousness_fatal_life_threatening_d,
                          src.incident_seriousness_d1,
                          src.incident_listedness_d,
                          src.incident_causality_assessment,
                          src.incident_event_medical_confirmation,
                          src.incident_event_country_occurred,
                          src.incident_reporter_country,
                          src.incident_reporter_qualification,
                          src.incident_reporter_organisation,
                          src.incident_reporter_hcp_reported,
                          src.reporter_name,
                          src.incident_patient_full_name,
                          src.incident_patient_age,
                          src.incident_patient_age_unit,
                          src.incident_patient_gender,
                          src.incident_patient_birth_date,
                          src.incident_patient_age_group,
                          src.incident_patient_investigation_id,
                          src.incident_patient_is_pregnant_flag,
                          src.incident_patient_death_date,
                          src.incident_patient_autopsy_flag,
                          src.incident_patient_death_cause_reported_meddra_code_llt,
                          src.incident_patient_death_cause_determined_meddra_code_llt,
                          src.incident_patient_medcial_history_description,
                          src.incident_patient_medical_history_meddra_code,
                          src.incident_patient_drug_history_reported_drug,
                          src.incident_product_id,
                          src.incident_product_sort_order,
                          src.incident_drug_reported_name,
                          src.incident_drug_coded_name_mpid,
                          src.incident_drug_coded_name,
                          src.product_group_name,
                          src.incident_drug_substance_name,
                          src.incident_drug_substance_group_name,
                          src.incident_drug_substance_strength_value_d,
                          src.incident_drug_role,
                          src.incident_drug_blinding_status,
                          src.incident_drug_authorisation_id,
                          src.incident_drug_authorisation_country,
                          src.incident_drug_authorisation_holder,
                          src.incident_drug_pharm_form_description,
                          src.incident_drug_pharm_form_description_distinct,
                          src.incident_drug_pharm_form_term_id,
                          src.incident_drug_pharm_form_term_id_distinct,
                          src.incident_drug_dosage_roa_code_id,
                          src.incident_drug_dosage_roa_code_id_distinct,
                          src.incident_drug_dosage_roa_text,
                          src.incident_drug_dosage_roa_text_distinct,
                          src.incident_drug_dose_d,
                          src.incident_drug_dose_distinct_d,
                          src.incident_drug_dose_interval_d,
                          src.incident_drug_dose_interval_distinct_d,
                          src.incident_drug_batch_num,
                          src.incident_drug_batch_num_distinct,
                          src.incident_drug_dosage_admin_start_end_date_d,
                          src.incident_drug_dosage_admin_start_end_date_distinct_d,
                          src.incident_drug_administration_frequency,
                          src.incident_drug_administration_frequency_distinct,
                          src.incident_drug_administration_duration_d,
                          src.incident_drug_administration_duration_distinct_d,
                          src.incident_drug_dose_description,
                          src.incident_drug_dose_description_distinct,
                          src.incident_drug_dose_cumulative_d,
                          src.incident_drug_action_taken,
                          src.incident_drug_additional_info_code,
                          src.incident_drug_indication,
                          src.incident_drug_indication_meddra_code,
                          src.product_name_coded_conmed,
                          src.product_name_coded_interacting,
                          src.incident_event_sort_order,
                          src.incident_event_id,
                          src.incident_event_as_reported,
                          src.incident_event_meddra_soc_d,
                          src.incident_event_meddra_hlgt_d,
                          src.incident_event_meddra_hlt_d,
                          src.incident_event_meddra_pt_d,
                          src.incident_event_meddra_llt_d,
                          src.incident_event_seriousness_d,
                          src.incident_event_seriousness_fatal,
                          src.incident_event_seriousness_life_threatening,
                          src.incident_event_seriousness_hospitalisation,
                          src.incident_event_seriousness_disabling,
                          src.incident_event_seriousness_congential_anomaly,
                          src.incident_event_seriousness_medically_important,
                          src.incident_event_outcome,
                          src.incident_event_start_date,
                          src.incident_event_stop_date,
                          src.incident_event_intensity,
                          src.incident_drug_event_assessment_result_determined_d,
                          src.incident_drug_event_assessment_result_reported_d,
                          src.incident_drug_event_assessment_result_worsecase_d,
                          src.incident_drug_event_listedness_primary,
                          src.incident_drug_event_assessment_datasheet_d,
                          src.susar_d,
                          src.incident_drug_event_start_time_interval_d,
                          src.incident_drug_event_end_time_interval_d,
                          src.incident_drug_event_recur,
                          src.incident_event_duration,
                          src.incident_drug_event_dechallenge,
                          src.incident_drug_event_rechallenge,
                          src.incident_narrative,
                          src.incident_sender_comments,
                          src.keyword,
                          src.keyword_classification,
                          src.report_type,
                          src.incident_case_identifier_d,
                          src.incident_event_adjudication_result_d,
                          src.entity_id,
                          src.incident_drug_whodd_code,
                          src.incident_drug_whodd_name,
                          src.incident_drug_whodd_prodtype,
                          src.atc_code,
                          src.atc_name );

         /***********IMPORT DATA END LOG***********/
            exception
                when others then
                    for e_indx in 1..sql%bulk_exceptions.count loop
                        e_errno := sql%bulk_exceptions(e_indx).error_code;
                        e_msg := sqlerrm(-e_errno);
                        e_idx := sql%bulk_exceptions(e_indx).error_index;
                        insert into halo.dimension_import_failure (
                            sr_num,
                            master_id,
                            revision,
                            entity_id,
                            err_code,
                            err_msg,
                            db_object
                        ) values ( seq_mart_import_fail.nextval,
                                   v_master_list(e_idx).master_id,
                                   v_master_list(e_idx).revision,
                                   p_entity_id,
                                   e_errno,
                                   e_msg,
                                   v_db_object );

                    end loop;
            end;

            d_rows_affected := d_rows_affected + sql%rowcount;
            commit;
        end loop;

        close master_id_list;
--------------------delete for product or event from dimension
        begin
            delete from halo.icsr_event_product_line a
            where
                    a.entity_id = p_entity_id
                and not exists (
                    select
                        gpm.master_id,
                        gpm.revision,
                        gec_iv.id,
                        ge23gk.id,
                        gpm.entity_id
                    from
                             halo.gom_process_master gpm
                        join halo.gom_e2br3_g_k ge23gk on gpm.master_id = ge23gk.master_id
                                                          and gpm.revision = ge23gk.revision
                                                          and ge23gk.entity_id = gpm.entity_id
                        join halo.gom_e2br3_e   gec_iv on gec_iv.master_id = gpm.master_id
                                                        and gec_iv.revision = gpm.revision
                                                        and gec_iv.entity_id = gpm.entity_id
                    where
                            gpm.master_coreprocess = 1
                        and gpm.master_id = a.incident_master_id
                        and gpm.revision = a.record_revision
                        and ge23gk.id = a.incident_product_id
                        and gec_iv.id = a.incident_event_id
                        and gpm.entity_id = a.entity_id
                );

        exception
            when others then
                rollback;
                pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE Deleting events records from dimension. '
                                                       || ' '
                                                       || sqlerrm
                                                       || ' '
                                                       || sqlcode
                                                       || ' '
                                                       || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

        end;

        pkg_dim_agg_rep_log.proc_dim_activity_log('Completed run for entity id '
                                                  || p_entity_id
                                                  || '. ACTIVITY STATUS : END INCREMENTAL SUCCESSFULLY. TOTAL '
                                                  || d_rows_affected
                                                  || ' ROWS UPDATED. ', v_db_object, p_entity_id);

    exception
        when others then
            pkg_dim_agg_rep_log.proc_dim_error_log('ERROR IN PROCEDURE'
                                                   || ' '
                                                   || sqlerrm
                                                   || ' '
                                                   || sqlcode
                                                   || ' '
                                                   || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);
    end;

end pkg_mart_evnt_prod_line_import;
/

