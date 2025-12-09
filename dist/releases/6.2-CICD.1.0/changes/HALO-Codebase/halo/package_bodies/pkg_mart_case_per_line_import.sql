-- liquibase formatted sql
-- changeset HALO:1764246390510 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_case_per_line_import.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_case_per_line_import.sql:null:d2cc107c2d037c7f300d03919b33cd3b39b77840:create

create or replace package body halo.pkg_mart_case_per_line_import as
/******************************************************************************
    NAME:       proc_incr_load
    PURPOSE:    ETL Procedure for data refresh in Product table ICSR_CASE_PER_LINE
    AUTHOR:     Ritu
    Ver         Date        Author     Description
    ---------   ----------  ---------  ------------------------------------
    9.0         2025/10/13  AA          HLP-15363: Change the case and join condition for incident_event_adjudication_result_d
    8.0         2025/07/16  Amit Kr.    HLP-13744: Performance Improvement: Removed logging procedures proc_mart_activity_log & proc_mart_error_log
                                            Used PKG_DIM_AGG_REP_LOG package for activity log and error log
    7.0     	2025/07/11  UKS         HLP-13744: Performance Improvement: Added p_entity_id and p_fetch_size in proc_incr_load procedure
                                            Used TEMP_ICSR_XXXXXXX_AGG_REP_LOAD tables with pre-aggregated data
    6.0         2025/05/29  UKS         HLP-13253:Updated code to add following columns for African UNION
                                            1)INCIDENT_DRUG_WHODD_CODE_PRIMARY,              
                                            2)INCIDENT_DRUG_WHODD_NAME_PRIMARY,       
                                            3)INCIDENT_DRUG_WHODD_PRODTYPE_PRIMARY,      
                                            4)INCIDENT_DRUG_WHODD_ATC_CODE_PRIMARY,     
                                            5)INCIDENT_DRUG_WHODD_ATC_NAME_PRIMARY,      
                                            6)INCIDENT_DRUG_WHODD_SUSPECTS_D,       
                                            7)INCIDENT_DRUG_WHODD_CONMED_D,      
                                            8)INCIDENT_DRUG_WHODD_INTERACTING_D,     
                                            9)INCIDENT_DRUG_WHODD_NOTADMIN_D
    5.0         2025/01/24  UKS         HLP-12189:Updated logic for fields Events Nonserious D1 & Event Nonserious Pt D1
    4.0         2025/01/13  HB          HLP-11396 Updated the logic for Event_Adjudication_Result column.
    3.0         2025/01/13  HB          HLP-10961 Updated the logic for case_intake_id column pass master_id insted of linked_master_id
    2.0         2025/01/13  UKS         HLP-11087: modified logic for columns
                                            1)incident_drug_coded_title_conmeds_d
                                            2)incident_drug_coded_title_interacting_d
    1.0         2024/07/16  Ritu        Created this Procedure

******************************************************************************/

    procedure proc_incr_load (
        p_entity_id  in number,
        p_fetch_size in number default 1
    ) is

        v_db_object     varchar2(4000) := 'PKG_MART_CASE_PER_LINE_IMPORT.PROC_INCR_LOAD';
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
            --            AND last_modified_date >= v_last_run;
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
                    -- EXIT WHEN MASTER_ID_LIST%NOTFOUND;
            exit when v_master_list.count = 0;
            begin
                forall indx in v_master_list.first..v_master_list.last save exceptions
                    merge into halo.icsr_case_per_line tgt
                    using (
                        select
                            incident_master_id,
                            master_orgentity_id,
                            master_title,
                            case_intake_id,
                            record_revision,
                            workflow,
                            revision_complete,
                            incident_sender_firstsender,
                            incident_sender_type,
                            incident_sender_organisation,
                            current_workflow_state,
                            assigned_group,
                            assigned_user,
                            incident_wf_task_due_date,
                            workflow_due_date,
                            incident_last_modified_date,
                            record_revision_deactivated,
                            incident_sender_nullification,
                            incident_sender_nullification_reason,
                            incident_priority,
                            incident_sender_unique_report_id,
                            incident_nonvalid_flag,
                            incident_company_number,
                            incident_sender_wwucid,
                            incident_report_type,
                            incident_latest_receipt_date,
                            incident_first_receipt_date,
                            record_createtime,
                            incident_record_created_by_user,
                            last_task_completed_user,
                            affiliate_incident_creation_date_d,
                            incident_expedited_report_criteriafulfilled,
                            incident_study_type,
                            incident_study_number,
                            incident_study_reg_number_d,
                            incident_study_arm,
                            incident_seriousness,
                            incident_seriousness_fatal_life_threatening_d,
                            incident_seriousness_d1,
                            incident_listedness_d,
                            incident_causality_assessment,
                            case
                                when incident_seriousness = 'Yes'
                                     and susar_charval1 in ( 1, null )
                                     and incident_listedness_d in ( 'UNLISTED', 'UNKNOWN' ) then
                                    'SUSAR'
                                else
                                    'Non-SUSAR'
                            end as susar_d,
                            incident_event_medical_confirmation_d,
                            incident_event_country_occurred,
                            incident_reporter_country,
                            incident_reporter_qualification,
                            incident_reporter_organisation,
                            incident_reporter_hcp_reported,
                            incident_patient_full_name,
                            incident_patient_age,
                            incident_patient_age_unit,
                            incident_patient_gender,
                            incident_patient_investigation_id,
                            incident_patient_birth_date,
                            incident_patient_age_group,
                            incident_patient_is_pregnant_flag,
                            incident_patient_pregnancy_gestation_period_event_d,
                            incident_patient_death_date,
                            incident_patient_autopsy_flag,
                            incident_patient_death_cause_reported_meddra_llt_d,
                            incident_patient_death_cause_determined_meddra_llt_d,
                            incident_patient_medcial_history_description,
                            incident_patient_medical_history_meddra_code,
                            incident_patient_drug_history_reported_drug,
                            incident_drug_reported_name_primary_d,
                            incident_drug_coded_title_d,
                            incident_drug_coded_group_title_d,
                            incident_drug_substance_name,
                            incident_drug_substance_strength_value_d,
                            incident_drug_role,
                            incident_drug_blinding_status,
                            incident_drug_authorisation_id,
                            incident_drug_authorisation_country,
                            incident_drug_authorisation_holder,
                            incident_drug_pharm_form_description,
                            incident_drug_pharm_form_term_id,
                            incident_drug_dosage_roa_code_id,
                            incident_drug_dosage_roa_textlisted,
                            incident_drug_dose_d,
                            incident_drug_dose_interval_d,
                            incident_drug_batch_num,
                            incident_drug_dosage_admin_start_end_date_d,
                            incident_drug_administration_duration_d,
                            incident_drug_dose_description,
                            incident_drug_dose_cumulative_d,
                            incident_drug_action_taken,
                            incident_drug_additional_info_code,
                            incident_drug_indication,
                            incident_drug_indication_meddra_code,
                            incident_drug_reported_name_other_suspect_d,
                            incident_drug_coded_title_other_suspect_d,
                            incident_drug_coded_title_conmeds_d,
                            incident_drug_coded_title_interacting_d,
                            incident_drug_coded_title_notadmin_d,
                            incident_event_as_reported_d,
                            incident_event_meddra_soc_d,
                            incident_event_meddra_pt_d,
                            incident_event_meddra_llt_d,
                            fatal_lt_events_llt_d,
                            fatal_lt_events_pt_d,
                            event_seriousness_d1,
                            event_seriousness_pt_d1,
                            events_serious_d1,
                            event_serious_pt_d1,
                            events_nonserious_d1,
                            event_nonserious_pt_d1,
                            incident_event_outcome_d,
                            incident_event_start_date_d,
                            incident_event_stop_date_d,
                            incident_event_intensity,
                            incident_narrative,
                            incident_sender_comments,
                            keyword,
                            keyword_classification,
                            incident_case_identifier_d,
                            incident_linked_report,
                            incident_event_adjudication_result_d,
                                /* Commented, on hold due to HLP 11482
                                UDI_DI,
                                DEV_CLASS_MDD,
                                DEV_CLASS_IVDD,
                                DEV_CLASS_MDR,
                                DEV_CLASS_IVDR,
                                DEV_TYPE,
                                UDI_DI_BASIC,
                                NOMENCLATURE_CODE,
                                MODEL_NUM,
                                SERIAL_NUM,
                                LOT_BATCH_NUM,
                                DEV_MFR_DATE,
                                DEV_RETURNED_TO_MFR,
                                IMPLANT_FACILITY_NAME,
                                IMPLANTED_DATE_FROM,
                                BR_IMPLANT_SURGEON,
                                DEV_IMPLANT_REASON,
                                EXPLANT_FACILITY_NAME,
                                EXPLANTED_DATE_FROM,
                                BR_EXPLANT_SURGEON,
                                EXPLANT_INDICATION,
                                IMPLANT_LEFTRIGHT,
                                IMPLANT_FILLER,
                                IMPLANT_PROFILE,
                                IMPLANT_VOLUME,
                                INCISION_SITE,
                                MUSCLE_PLACEMENT,
                                CERTIFYING_AUTH,
                                CERTIFYING_AUTH_NUM,
                                NUM_PATIENTS_INVOLVED,
                                DEV_EVENT_DESC,
                                PRELIM_ANALYSIS,
                                ROOT_CAUSES,
                                CORRECTIVE_ACTION,
                                FINAL_COMMENTS_NARRATIVE, */
                            annex_e,
                            annex_f,
                            annex_a,
                            annex_g,
                            entity_id,
                            incident_drug_whodd_code_primary,
                            incident_drug_whodd_name_primary,
                            incident_drug_whodd_product_code_primary,
                            atc_code,
                            atc_name,
                            incident_drug_whodd_name_primary1,
                            incident_drug_whodd_name_primary2,
                            incident_drug_whodd_name_primary3,
                            incident_drug_whodd_name_primary4
                        from
                            (
                                select
                                    gpm.master_id                                                     as incident_master_id,
                                    (
                                        select
                                            gpm1.master_title
                                        from
                                            halo.gom_process_master gpm1
                                        where
                                                nvl(gpm1.master_deactivated, 0) = 0
                                            and gpm1.current_revision = 1
                                            and gpm1.master_id = gpm.master_orgentity_id
                                    )                                                                 as master_orgentity_id,
                                    gpm.master_title                                                  as master_title,
                                    rec_lvl.case_intake_id,
                                    rec_lvl.susar_charval1,
                                    gpm.revision                                                      as record_revision,
                                    (
                                        select
                                            gwf1.wf_name
                                        from
                                            halo.gom_wf gwf1
                                        where
                                            gwf1.wf_id = gpm.master_wf_id
--                                                AND gwf1.entity_id = gpm.entity_id
                                    )                                                                 as workflow,
                                    decode(gpm.master_workflow_complete, 0, 'No', 'Yes')              as revision_complete,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 503
                                            and lk.lv_numval1 = gec.c_1_8_2
                                    )                                                                 as incident_sender_firstsender,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 505
                                            and lk.lv_numval1 = gec.c_3_1
                                    )                                                                 as incident_sender_type,
                                    gec.c_3_2                                                         as incident_sender_organisation
                                    ,
                                    case
                                        when rec_lvl.wf_task_instance_completed = 0 then
                                            rec_lvl.wf_task_name
                                        else
                                            'COMPLETED'
                                    end                                                               as current_workflow_state,
                                    (
                                        select
                                            gu.usergroup_name
                                        from
                                            halo.gom_wf_tasks   gwt,
                                            halo.gom_usergroups gu
                                        where
                                                gwt.wf_task_assignment_1 = gu.usergroup_id
                                            and gwt.wf_task_id = rec_lvl.wf_task_instance_taskid
--                                                AND gpm.entity_id = gwt.entity_id
                                    )                                                                 as assigned_group,
                                    gpm.master_user_id                                                as assigned_user,
                                    to_char(rec_lvl.wf_task_instance_dueby, 'DD-MON-YYYY')            as incident_wf_task_due_date,
                                    to_char(gpm.master_duedate, 'DD-MON-YYYY')                        as workflow_due_date,
                                    to_char(gpm.last_modified_date, 'DD-MON-YYYY')                    as incident_last_modified_date,
                                    decode(gpm.master_deactivated, 1, 'YES', 'NO')                    as record_revision_deactivated,
                                    gec.c_1_11_1                                                      as incident_sender_nullification
                                    ,
                                    gec.c_1_11_2                                                      as incident_sender_nullification_reason
                                    ,
                                    gpm.master_priority                                               as incident_priority,
                                    gec.c_1_1                                                         as incident_sender_unique_report_id
                                    ,
                                    decode(gec.invalid_case, 1, 'YES', 'NO')                          as incident_nonvalid_flag,
                                    gpm.source_system_ref                                             as incident_company_number,
                                    gec.c_1_8_1                                                       as incident_sender_wwucid,
                                    (
                                        select
                                            glv.lv_charval1
                                        from
                                            halo.gom_lv glv
                                        where
                                                glv.lv_refid = 500
                                            and glv.lv_numval1 = gec.c_1_3
                                    )                                                                 as incident_report_type,
                                    (
                                        case
                                            when upper(gec.c_1_5) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                       'NASK', 'NINF', 'PINF' ) then
                                                gec.c_1_5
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
                                                    end
                                            else
                                                null
                                        end
                                    )                                                                 as incident_latest_receipt_date
                                    ,
                                    (
                                        case
                                            when upper(gec.c_1_4) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                       'NASK', 'NINF', 'PINF' ) then
                                                gec.c_1_4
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
                                                    end
                                            else
                                                null
                                        end
                                    )                                                                 as incident_first_receipt_date,
                                    to_char(gpm.master_createtime, 'DD-MON-YYYY HH24:MM:SS')          as record_createtime,
                                    gpm.master_created_by                                             as incident_record_created_by_user
                                    ,
                                    rec_lvl.wf_task_instance_login_user_id                            as last_task_completed_user,
                                    rec_lvl.affiliate_incident_creation_date_d,
                                    gec.c_1_7                                                         as incident_expedited_report_criteriafulfilled
                                    ,
                                    (
                                        select
                                            glv.lv_charval1
                                        from
                                            halo.gom_lv glv
                                        where
                                                glv.lv_refid = 506
                                            and glv.lv_numval1 = gec.c_5_4
                                    )                                                                 as incident_study_type,
                                    gec.c_5_3                                                         as incident_study_number,
                                    rec_lvl.incident_study_reg_number_d,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv glv
                                        where
                                                lv_refid = 102573
                                            and lv_numval1 = gec.study_arm
                                    )                                                                 as incident_study_arm,
                                    tspl.incident_seriousness,
                                    tspl.incident_seriousness_fatal_life_threatening_d,
                                    tspl.incident_seriousness_d1,
                                    decode(
                                        nvl((
                                            select
                                                max(
                                                    case
                                                        when gegk9i_i.g_k_9_i_2_r_listedness = '3'
                                                             or gegk9i_i.g_k_9_i_2_r_listedness is null then
                                                            1
                                                        when gegk9i_i.g_k_9_i_2_r_listedness = '2' then
                                                            2
                                                        when gegk9i_i.g_k_9_i_2_r_listedness = '1' then
                                                            0
                                                    end
                                                )
                                            from
                                                halo.gom_e2br3_g_k_9_i gegk9i_i
                                            where
                                                    gegk9i_i.master_id = gpm.master_id
                                                and gegk9i_i.revision = gpm.revision
                                                and gegk9i_i.entity_id = gpm.entity_id
                                                and exists(
                                                    select
                                                        1
                                                    from
                                                        halo.gom_e2br3_g_k ggk
                                                    where
                                                            ggk.g_k_1 = 1
                                                        and ggk.master_id = gegk9i_i.master_id
                                                        and ggk.revision = gegk9i_i.revision
                                                        and ggk.id = gegk9i_i.product_id
                                                        and ggk.entity_id = gegk9i_i.entity_id
                                                )
                                        ),
                                            4),
                                        2,
                                        'UNLISTED',
                                        0,
                                        'LISTED',
                                        1,
                                        'UNKNOWN',
                                        null
                                    )                                                                 as incident_listedness_d,
                                    rec_lvl.incident_causality_assessment,
                                    tspl.incident_event_medical_confirmation_d,
                                    tspl.incident_event_country_occurred,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                ge2c2r.c_2_r_3 = lk.lv_charval2
                                            and lk.lv_refid = 1
                                    )                                                                 as incident_reporter_country,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                ge2c2r.c_2_r_4 = to_char(lk.lv_numval1)
                                            and lk.lv_refid = 507
                                    )                                                                 as incident_reporter_qualification
                                    ,
                                    ge2c2r.c_2_r_2_1                                                  as incident_reporter_organisation
                                    ,
                                    decode(gec.hcpreported, 0, 'NO', 1, 'YES',
                                           2, 'NA', 3, 'UNKNOWN', null)                               as incident_reporter_hcp_reported
                                           ,
                                    ge2b3d.d_1                                                        as incident_patient_full_name,
                                    ge2b3d.d_2_2a                                                     as incident_patient_age,
                                    (
                                        select
                                            lk.lv_charval2
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 508
                                            and to_char(lk.lv_charval1) = ge2b3d.d_2_2b
                                    )                                                                 as incident_patient_age_unit,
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
                                    )                                                                 as incident_patient_gender,
                                    ge2b3d.d_1_1_4                                                    as incident_patient_investigation_id
                                    ,
                                    case
                                        when upper(ge2b3d.d_2_1) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                      'NASK', 'NINF', 'PINF' ) then
                                            ge2b3d.d_2_1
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
                                                end
                                        else
                                            null
                                    end                                                               as incident_patient_birth_date,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 510
                                            and lk.lv_numval1 = ge2b3d.d_2_3
                                    )                                                                 as incident_patient_age_group,
                                    kwrds.incident_patient_is_pregnant_flag,
                                    rec_lvl.incident_patient_pregnancy_gestation_period_event_d,
                                    case
                                        when upper(ge2b3d.d_9_1) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                      'NASK', 'NINF', 'PINF' ) then
                                            ( ge2b3d.d_9_1 )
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
                                                end
                                        else
                                            null
                                    end                                                               as incident_patient_death_date,
                                    (
                                        select
                                            lv_charval2
                                        from
                                            halo.gom_lv lk
                                        where
                                            lk.lv_refid in ( 502, 501 )
                                            and lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
                                    )                                                                 as incident_patient_autopsy_flag
                                    ,
                                    rec_lvl.incident_patient_death_cause_reported_meddra_code_llt     as incident_patient_death_cause_reported_meddra_llt_d
                                    ,
                                    rec_lvl.incident_patient_death_cause_determined_meddra_code_llt   as incident_patient_death_cause_determined_meddra_llt_d
                                    ,  --solved doubt( table name should be d_9_4_r )
                                    ge2b3d.d_7_2                                                      as incident_patient_medcial_history_description
                                    ,
                                    rec_lvl.incident_patient_medical_history_meddra_code,
                                    rec_lvl.incident_patient_drug_history_reported_drug,
                                    ge23gk.g_k_2_2                                                    as incident_drug_reported_name_primary_d
                                    ,
                                    (
                                        select
                                            pi.product_name_variation_display
                                        from
                                                 halo.map_reported_term m
                                            join halo.mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                                        where
                                            m.map_reported_term_id = ge23gk.map_reported_term_id
                                    )                                                                 as incident_drug_coded_title_d,
                                    ge23gk.drug_name_override                                         as incident_drug_coded_group_title_d
                                    ,
                                    tgkr.incident_drug_substance_name,
                                    tgkr.incident_drug_substance_strength_value_d,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_numval1 = ge23gk.g_k_1
                                            and lk.lv_refid = 514
                                    )                                                                 as incident_drug_role,
                                    decode(
                                        upper(ge23gk.g_k_2_5),
                                        'FALSE',
                                        'NO',
                                        'TRUE',
                                        'YES'
                                    )                                                                 as incident_drug_blinding_status
                                    ,
                                    ge23gk.g_k_3_1                                                    as incident_drug_authorisation_id
                                    ,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                ge23gk.g_k_3_2 = lk.lv_charval2
                                            and lk.lv_refid = 1
                                    )                                                                 as incident_drug_authorisation_country
                                    ,
                                    ge23gk.g_k_3_3                                                    as incident_drug_authorisation_holder
                                    ,
                                    tgkr.aggr_g_k_4_r_9_1                                             as incident_drug_pharm_form_description
                                    ,
                                    tgkr.aggr_g_k_4_r_9_2b                                            as incident_drug_pharm_form_term_id
                                    ,
                                    tgkr.drug_dosage_roa_code_id                                      as incident_drug_dosage_roa_code_id
                                    ,
                                    tgkr.aggr_g_k_4_r_10_1                                            as incident_drug_dosage_roa_textlisted
                                    ,
                                    tgkr.aggr_incident_drug_dose_d                                    as incident_drug_dose_d,
                                    tgkr.aggr_incident_drug_dose_interval_d                           as incident_drug_dose_interval_d
                                    ,
                                    tgkr.aggr_incident_drug_batch_num                                 as incident_drug_batch_num,
                                    nvl(tgkr.aggr_incident_drug_dosage_admin_start_end_date_d, 'UNK') as incident_drug_dosage_admin_start_end_date_d
                                    ,
                                    nvl(tgkr.aggr_incident_drug_administration_duration_d, 'UNK')     as incident_drug_administration_duration_d
                                    ,
                                    tgkr.aggr_incident_drug_dose_description                          as incident_drug_dose_description
                                    ,
                                    (
                                        select
                                            listagg(distinct
                                                case
                                                    when ge23gk_i.g_k_5b is not null then
                                                        ge23gk_i.g_k_5a
                                                        || ' '
                                                        || ge23gk_i.g_k_5b
                                                    else
                                                        'UNK'
                                                end, '' on overflow truncate '...' without count)
                                        from
                                            halo.gom_e2br3_g_k ge23gk_i
                                        where
                                                ge23gk_i.master_id = gpm.master_id
                                            and ge23gk_i.revision = gpm.revision
                                            and ge23gk_i.entity_id = gpm.entity_id
                                            and ge23gk_i.sort_order = 1
                                            and ge23gk_i.g_k_1 = 1
                                        group by
                                            ge23gk_i.master_id,
                                            ge23gk_i.revision
                                    )                                                                 as incident_drug_dose_cumulative_d
                                    ,
                                    (
                                        select
                                            lk.lv_charval1
                                        from
                                            halo.gom_lv lk
                                        where
                                                lk.lv_refid = 515
                                            and lk.lv_numval1 = ge23gk.g_k_8
                                    )                                                                 as incident_drug_action_taken,
                                    tgkr.incident_drug_additional_info_code,
                                    tgkr.incident_drug_indication,
                                    tgkr.incident_drug_indication_meddra_code,
                                    tgked.incident_drug_reported_name_other_suspect_d,--updated in v0.4
                                    tgked.incident_drug_coded_title_other_suspect_d,--updated in v0.4

                                    tgked.incident_drug_coded_title_conmeds_d,--updated in v0.4
                                    tgked.incident_drug_coded_title_interacting_d, --updated in v0.4
                                    tgked.incident_drug_coded_title_notadmin_d, --updated in v0.4
                                    tspl.incident_event_as_reported_d,
                                    tspl.incident_event_meddra_soc_d,
                                    tspl.incident_event_meddra_pt_d,
                                    tspl.incident_event_meddra_llt_d,
                                    tspl.fatal_lt_events_llt_d,
                                    tspl.fatal_lt_events_pt_d,
                                    tspl.event_seriousness_d1,
                                    tspl.event_seriousness_pt_d1,
                                    tspl.events_serious_d1,
                                    tspl.event_serious_pt_d1,
                                    tspl.events_nonserious_d1,
                                    tspl.event_nonserious_pt_d1,
                                    nvl(tspl.incident_event_outcome_d, '')                            as incident_event_outcome_d,
                                    tspl.incident_event_start_date_d,
                                    (
                                        case
                                            when tspl.total_outcome = tspl.total_event then
                                                tspl.max_e_i_5
                                            else
                                                'Ongoing'
                                        end
                                    )                                                                 as incident_event_stop_date_d,
                                    tspl.incident_event_intensity,
                                    geh.h_1                                                           as incident_narrative,
                                    geh.h_4                                                           as incident_sender_comments,
                                    kwrds.keyword,
                                    kwrds.keyword_classification,
                                    rec_lvl.incident_case_identifier_d,
                                    rec_lvl.incident_linked_report,
										------------extra-----------
--         HLP-11396 Updated logic for Event_adjudication_Result

                                    (
                                        select
                                            listagg(
                                                case
                                                    when e2br3.e_i_1_2 is not null then
                                                        e2br3.e_i_1_2 || ':'  --HLP-15363
                                                    else
                                                        ''
                                                end
                                                ||(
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
                                                || gea.event_adjudication_result, '; ' on overflow truncate) within group(
                                            order by
                                                gea.event_pt
                                            )
                                        from
                                            halo.gom_event_adjudication gea
                                            left join halo.gom_e2br3_e            e2br3 on e2br3.master_id = gea.master_id --HLP-15363
                                                                                and e2br3.revision = gea.revision
                                                                                and e2br3.e_i_2_1b_pt_code = gea.event_pt
                                        where
                                                gpm.master_id = gea.master_id
                                            and gpm.revision = gea.revision
                                            and gpm.entity_id = gea.entity_id
                                    )                                                                 as incident_event_adjudication_result_d
 -- below code commented as incident_event_ring_messmer_grade is not required as part of JIRA HLP-11396                                                                                                                                                                ,
--                                        (
--                                            SELECT
--                                                lv.lv_charval1
--                                            FROM
--                                                halo.gom_lv lv
--                                            WHERE
--                                                    lv.lv_refid = 104278
--                                                AND lv.lv_charval2 = gea.grade
--                                        )                                                        AS incident_event_ring_messmer_grade
                                     --   ,
                                     /* Commented, on hold due to HLP 11482
                                        ,G_K_DEVICE.UDI_DI                                        AS UDI_DI
                                        ,
                                        G_K_DEVICE.DEV_CLASS_MDD                                 AS DEV_CLASS_MDD
                                        ,
                                        G_K_DEVICE.DEV_CLASS_IVDD                                AS DEV_CLASS_IVDD
                                        ,
                                        G_K_DEVICE.DEV_CLASS_MDR                                 AS DEV_CLASS_MDR
                                        ,
                                        G_K_DEVICE.DEV_CLASS_IVDR                                AS DEV_CLASS_IVDR
                                        ,
                                        G_K_DEVICE.DEV_TYPE                                      AS DEV_TYPE
                                        ,
                                        G_K_DEVICE.UDI_DI_BASIC                                  AS UDI_DI_BASIC
                                        ,
                                        G_K_DEVICE.NOMENCLATURE_CODE                             AS NOMENCLATURE_CODE
                                         ,
                                        G_K_DEVICE.MODEL_NUM                                     AS MODEL_NUM
                                        ,
                                        G_K_DEVICE.SERIAL_NUM                                    AS SERIAL_NUM
                                        ,
                                        G_K_DEVICE.LOT_BATCH_NUM                                 AS LOT_BATCH_NUM
                                        ,
                                        TO_CHAR(G_K_DEVICE.DEV_MFR_DATE,'DD-MON-YYYY')           AS DEV_MFR_DATE

                                        ,
                                        DECODE(G_K_DEVICE.DEV_RETURNED_TO_MFR,NULL,'N','Y')      AS DEV_RETURNED_TO_MFR
                                          ,
                                        G_K_DEVICE.IMPLANT_FACILITY_NAME                         AS IMPLANT_FACILITY_NAME
                                            ,
                                        TO_CHAR(G_K_DEVICE.IMPLANTED_DATE_FROM,'DD-MON-YYYY')    AS IMPLANTED_DATE_FROM
                                            ,
                                        G_K_DEVICE.BR_IMPLANT_SURGEON                            AS BR_IMPLANT_SURGEON
                                            ,
                                        G_K_DEVICE.DEV_IMPLANT_REASON                            AS DEV_IMPLANT_REASON
                                             ,
                                        G_K_DEVICE.EXPLANT_FACILITY_NAME                         AS EXPLANT_FACILITY_NAME
                                            ,
                                        TO_CHAR(G_K_DEVICE.EXPLANTED_DATE_FROM,'DD-MON-YYYY')    AS EXPLANTED_DATE_FROM
                                            ,
                                        G_K_DEVICE.BR_EXPLANT_SURGEON                            AS BR_EXPLANT_SURGEON
                                            ,
                                        G_K_DEVICE.EXPLANT_INDICATION                            AS EXPLANT_INDICATION
                                            ,
                                        G_K_DEVICE.IMPLANT_LEFTRIGHT                             AS IMPLANT_LEFTRIGHT
                                            ,
                                        G_K_DEVICE.IMPLANT_FILLER                                AS IMPLANT_FILLER
                                            ,
                                        G_K_DEVICE.IMPLANT_PROFILE                               AS IMPLANT_PROFILE
                                            ,
                                        G_K_DEVICE.IMPLANT_VOLUME                                AS IMPLANT_VOLUME
                                            ,
                                        G_K_DEVICE.INCISION_SITE                                 AS INCISION_SITE
                                            ,
                                        G_K_DEVICE.MUSCLE_PLACEMENT                              AS MUSCLE_PLACEMENT
                                            ,
                                        G_K_DEVICE.CERTIFYING_AUTH                               AS CERTIFYING_AUTH
                                            ,
                                        G_K_DEVICE.CERTIFYING_AUTH_NUM                           AS CERTIFYING_AUTH_NUM
                                            ,
                                        ge2b3d.NUM_PATIENTS_INVOLVED                             AS  NUM_PATIENTS_INVOLVED
                                            ,
--                                        E2BR3_E.DEV_EVENT_DESC                                   AS DEV_EVENT_DESC
--                                            ,
                                         NULL                                                    AS DEV_EVENT_DESC
                                        ,
                                        MFR_INV.PRELIM_ANALYSIS                                  AS PRELIM_ANALYSIS
                                            ,
                                        MFR_INV.ROOT_CAUSES                                      AS ROOT_CAUSES
                                            ,
                                        MFR_INV.CORRECTIVE_ACTION                                AS CORRECTIVE_ACTION
                                            ,
                                        MFR_INV.FINAL_COMMENTS_NARRATIVE                         AS FINAL_COMMENTS_NARRATIVE
                                            ,
                                             Commented, on hold due to HLP 11482*/,
                                    (
                                        select
                                            listagg(nvl2(imdrf.parent_code, imdrf.parent_code || ' > ', null)
                                                    || imdrf.code
                                                    || ' > '
                                                    || imdrf.term
                                                    || ' ('
                                                    || imdrf.definition
                                                    || ')',
                                                    '; ' on overflow truncate) a
                                        from
                                                 halo.mir_patient_info p_info
                                            join halo.mir_patient_info_code_choice p_info_code_choice on p_info_code_choice.mir_patient_info_id = p_info.mir_patient_info_id
                                                                                                         and p_info_code_choice.mir_patient_info_choice_type_id = 4
                                            join halo.imdrf                        imdrf on imdrf.code = p_info_code_choice.mir_patient_info_choice_value
                                                                     and annex in ( 'E' )
                                        where
                                                gpm.master_id = p_info.master_id
                                            and gpm.revision = p_info.revision
                                    )                                                                 as annex_e,
                                    (
                                        select
                                            listagg(nvl2(imdrf.parent_code, imdrf.parent_code || ' > ', null)
                                                    || imdrf.code
                                                    || ' > '
                                                    || imdrf.term
                                                    || ' ('
                                                    || imdrf.definition
                                                    || ')',
                                                    '; ' on overflow truncate) a
                                        from
                                                 mir_patient_info p_info
                                            join mir_patient_info_code_choice p_info_code_choice on p_info_code_choice.mir_patient_info_id = p_info.mir_patient_info_id
                                                                                                    and p_info_code_choice.mir_patient_info_choice_type_id = 5
                                            join halo.imdrf                   imdrf on imdrf.code = p_info_code_choice.mir_patient_info_choice_value
                                                                     and annex in ( 'F' )
                                        where
                                                gpm.master_id = p_info.master_id
                                            and gpm.revision = p_info.revision
                                    )                                                                 as annex_f,
                                    (
                                        select
                                            listagg(nvl2(imdrf.parent_code, imdrf.parent_code || ' > ', null)
                                                    || imdrf.code
                                                    || ' > '
                                                    || imdrf.term
                                                    || ' ('
                                                    || imdrf.definition
                                                    || ')',
                                                    '; ' on overflow truncate) a
                                        from
                                                 gom_e2br3_e_x_references ref
                                            join halo.imdrf imdrf on imdrf.code = ref.ref_value
                                                                     and annex in ( 'A' )
                                        where
                                                gpm.master_id = ref.master_id
                                            and gpm.revision = ref.revision
                                    )                                                                 as annex_a,
                                    (
                                        select
                                            listagg(nvl2(imdrf.parent_code, imdrf.parent_code || ' > ', null)
                                                    || imdrf.code
                                                    || ' > '
                                                    || imdrf.term
                                                    || ' ('
                                                    || imdrf.definition
                                                    || ')',
                                                    '; ' on overflow truncate) a
                                        from
                                                 halo.gom_dev_mfr_inv mfr_inv
                                            join halo.gom_dev_mfr_inv_code_choice p_info_code_choice on p_info_code_choice.gom_dev_mfr_inv_id = mfr_inv.gom_dev_mfr_inv_id
                                                                                                        and p_info_code_choice.code_choice_type_id = 9
                                            join halo.imdrf                       imdrf on imdrf.code = p_info_code_choice.code_choice_value
                                                                     and annex in ( 'G' )
                                        where
                                                gpm.master_id = mfr_inv.master_id
                                            and gpm.revision = mfr_inv.revision
                                    )                                                                 as annex_g,
                                    gpm.entity_id                                                     as entity_id,
--                                   ge23gk.WHODRUG_ID 
                                    twd.whodrug_code                                                  as incident_drug_whodd_code_primary
                                    ,
                                    twd.whodrug_name                                                  as incident_drug_whodd_name_primary
                                    ,
                                    twd.whodrug_type                                                  as incident_drug_whodd_product_code_primary
                                    ,
--                                    (SELECT LISTAGG(DISTINCT
--                                    A.ATC_CODE,';' on overflow truncate) within group (order by A.whodd_c_atc_id asc)
--                                    FROM   HALO.WHODD_C_MED_PROD MP
--                                    JOIN   HALO.WHODD_C_THG_GRP G ON MP.MED_PROD_ID = G.MED_PROD_ID AND MP.WHODD_C_VERSION_ID = G.WHODD_C_VERSION_ID
--                                    JOIN   HALO.WHODD_C_ATC A ON G.ATC_CODE = A.ATC_CODE AND G.WHODD_C_VERSION_ID = A.WHODD_C_VERSION_ID
--                                    WHERE  MP.WHODD_C_VERSION_ID = (select whodd_c_version_id from halo.whodd_c_version
--                                    where short_version =ge23gk.whodrug_version and language_code = 'EN')
--                                    AND    MP.DRUG_CODE_L5 LIKE (ge23gk.whodrug_id||'%')
--                                    AND    A.language_code = 'EN') 
                                    tad.atc_code, 

--                                    (SELECT LISTAGG(DISTINCT
--                                    A.ATC_TEXT,';' on overflow truncate) within group (order by A.whodd_c_atc_id asc)
--                                    FROM   HALO.WHODD_C_MED_PROD MP
--                                    JOIN   HALO.WHODD_C_THG_GRP G ON MP.MED_PROD_ID = G.MED_PROD_ID AND MP.WHODD_C_VERSION_ID = G.WHODD_C_VERSION_ID
--                                    JOIN   HALO.WHODD_C_ATC A ON G.ATC_CODE = A.ATC_CODE AND G.WHODD_C_VERSION_ID = A.WHODD_C_VERSION_ID
--                                    WHERE  MP.WHODD_C_VERSION_ID = (select whodd_c_version_id from halo.whodd_c_version
--                                    where short_version =ge23gk.whodrug_version and language_code = 'EN')
--                                    AND    MP.DRUG_CODE_L5 LIKE (ge23gk.whodrug_id||'%')
--                                    AND    A.language_code = 'EN' )
                                    tad.atc_text                                                      as atc_name,
                                    twd.whodrug_name_os                                               as incident_drug_whodd_name_primary1
                                    ,
                                    twd.whodrug_name_cmd                                              as incident_drug_whodd_name_primary2
                                    ,
                                    twd.whodrug_name_int                                              as incident_drug_whodd_name_primary3
                                    ,
                                    twd.whodrug_name_nad                                              incident_drug_whodd_name_primary4
                                                                        
                                    -- table joins
                                from
                                         halo.gom_process_master gpm
                                    join halo.temp_icsr_rec_lvl_agg_rep_load    rec_lvl on gpm.master_id = rec_lvl.master_id
                                                                                        and gpm.revision = rec_lvl.revision
                                                                                        and gpm.entity_id = rec_lvl.entity_id
                                    left join halo.gom_e2br3_h                       geh on gpm.master_id = geh.master_id
                                                                      and gpm.revision = geh.revision
                                                                      and gpm.entity_id = geh.entity_id
                                    left join halo.gom_e2br3_c                       gec on gpm.master_id = gec.master_id
                                                                      and gpm.revision = gec.revision
                                                                      and gpm.entity_id = gec.entity_id
                                    left join halo.gom_e2br3_d                       ge2b3d on gpm.master_id = ge2b3d.master_id
                                                                         and gpm.revision = ge2b3d.revision
                                                                         and gpm.entity_id = ge2b3d.entity_id
                                    left join (
                                        select
                                            master_id,
                                            revision,
                                            entity_id,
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
                                    )                                      ge2c2r on gpm.master_id = ge2c2r.master_id
                                                and gpm.revision = ge2c2r.revision
                                                and gpm.entity_id = ge2c2r.entity_id
                                    left join halo.gom_e2br3_g_k                     ge23gk on gpm.master_id = ge23gk.master_id
                                                                           and gpm.revision = ge23gk.revision
                                                                           and gpm.entity_id = ge23gk.entity_id
                                                                           and ge23gk.g_k_1 = 1
                                                                           and ge23gk.sort_order = 1
                                    left join halo.temp_icsr_prod_g_k_r_agg_rep_load tgkr on gpm.master_id = tgkr.master_id
                                                                                             and gpm.revision = tgkr.revision
                                                                                             and ge23gk.id = tgkr.product_id
                                                                                             and gpm.entity_id = tgkr.entity_id
                                    left join halo.temp_icsr_keyword_agg_rep_load    kwrds on gpm.master_id = kwrds.master_id
                                                                                           and gpm.entity_id = kwrds.entity_id
                                    left join halo.temp_icsr_case_evnt_agg_rep_load  tspl on gpm.master_id = tspl.master_id
                                                                                            and gpm.revision = tspl.revision
                                                                                            and gpm.entity_id = tspl.entity_id
                                    left join halo.temp_icsr_case_prod_agg_rep_load  tgked on gpm.master_id = tgked.master_id
                                                                                             and gpm.revision = tgked.revision
                                                                                             and gpm.entity_id = tgked.entity_id
                                    left join halo.temp_icsr_whodd_data_agg_rep_load twd on gpm.master_id = twd.master_id
                                                                                            and gpm.revision = twd.revision
                                                                                            and gpm.entity_id = twd.entity_id
                                                                                            and ge23gk.id = twd.id
                                    left join halo.temp_icsr_atc_data_agg_rep_load   tad on tad.map_reported_term_id = ge23gk.map_reported_term_id  
--                                                                    AND TAD.WHODRUG_VERSION = ge23gk.WHODRUG_VERSION
                                                                                          and tad.entity_id = ge23gk.entity_id
                                                                                          and tad.whodd_c_version_id is not null
                                                                                    
                                    /* Commented, on hold due to HLP 11482
                                        LEFT JOIN HALO.GOM_E2BR3_G_K_DEVICE      G_K_DEVICE   ON gpm.master_id = G_K_DEVICE.master_id
                                                                                     AND gpm.revision = G_K_DEVICE.revision
                                                                                     AND gpm.entity_id = G_K_DEVICE.entity_id

                                        LEFT JOIN HALO.GOM_DEV_MFR_INV   MFR_INV     ON  gpm.master_id = MFR_INV.master_id
                                                                                     AND gpm.revision = MFR_INV.revision
                                                                                     AND gpm.entity_id = MFR_INV.entity_id
                                         */
                                where
                                        gpm.master_coreprocess = 1
                                    and gpm.master_wf_id = 901
                                    and gpm.master_id = v_master_list(indx).master_id
                                    and gpm.revision = v_master_list(indx).revision
                                    and gpm.entity_id = p_entity_id
                            ) a
                    ) src on ( src.incident_master_id = tgt.incident_master_id
                               and src.record_revision = tgt.record_revision
                               and src.entity_id = tgt.entity_id )
                    when matched then update
                    set tgt.master_orgentity_id = src.master_orgentity_id,
                        tgt.master_title = src.master_title,
                        tgt.case_intake_id = src.case_intake_id,
                        tgt.workflow = src.workflow,
                        tgt.revision_complete = src.revision_complete,
                        tgt.incident_sender_firstsender = src.incident_sender_firstsender,
                        tgt.incident_sender_type = src.incident_sender_type,
                        tgt.incident_sender_organisation = src.incident_sender_organisation,
                        tgt.current_workflow_state = src.current_workflow_state,
                        tgt.assigned_group = src.assigned_group,
                        tgt.assigned_user = src.assigned_user,
                        tgt.incident_wf_task_due_date = src.incident_wf_task_due_date,
                        tgt.workflow_due_date = src.workflow_due_date,
                        tgt.incident_last_modified_date = src.incident_last_modified_date,
                        tgt.record_revision_deactivated = src.record_revision_deactivated,
                        tgt.incident_sender_nullification = src.incident_sender_nullification,
                        tgt.incident_sender_nullification_reason = src.incident_sender_nullification_reason,
                        tgt.incident_priority = src.incident_priority,
                        tgt.incident_sender_unique_report_id = src.incident_sender_unique_report_id,
                        tgt.incident_nonvalid_flag = src.incident_nonvalid_flag,
                        tgt.incident_company_number = src.incident_company_number,
                        tgt.incident_sender_wwucid = src.incident_sender_wwucid,
                        tgt.incident_report_type = src.incident_report_type,
                        tgt.incident_latest_receipt_date = src.incident_latest_receipt_date,
                        tgt.incident_first_receipt_date = src.incident_first_receipt_date,
                        tgt.record_createtime = src.record_createtime,
                        tgt.incident_record_created_by_user = src.incident_record_created_by_user,
                        tgt.last_task_completed_user = src.last_task_completed_user,
                        tgt.affiliate_incident_creation_date_d = src.affiliate_incident_creation_date_d,
                        tgt.incident_expedited_report_criteriafulfilled = src.incident_expedited_report_criteriafulfilled,
                        tgt.incident_study_type = src.incident_study_type,
                        tgt.incident_study_number = src.incident_study_number,
                        tgt.incident_study_reg_number_d = src.incident_study_reg_number_d,
                        tgt.incident_study_arm = src.incident_study_arm,
                        tgt.incident_seriousness = src.incident_seriousness,
                        tgt.incident_seriousness_fatal_life_threatening_d = src.incident_seriousness_fatal_life_threatening_d,
                        tgt.incident_seriousness_d1 = src.incident_seriousness_d1,
                        tgt.incident_listedness_d = src.incident_listedness_d,
                        tgt.incident_causality_assessment = src.incident_causality_assessment,
                        tgt.susar_d = src.susar_d,
                        tgt.incident_event_medical_confirmation_d = src.incident_event_medical_confirmation_d,
                        tgt.incident_event_country_occurred = src.incident_event_country_occurred,
                        tgt.incident_reporter_country = src.incident_reporter_country,
                        tgt.incident_reporter_qualification = src.incident_reporter_qualification,
                        tgt.incident_reporter_organisation = src.incident_reporter_organisation,
                        tgt.incident_reporter_hcp_reported = src.incident_reporter_hcp_reported,
                        tgt.incident_patient_full_name = src.incident_patient_full_name,
                        tgt.incident_patient_age = src.incident_patient_age,
                        tgt.incident_patient_age_unit = src.incident_patient_age_unit,
                        tgt.incident_patient_gender = src.incident_patient_gender,
                        tgt.incident_patient_investigation_id = src.incident_patient_investigation_id,
                        tgt.incident_patient_birth_date = src.incident_patient_birth_date,
                        tgt.incident_patient_age_group = src.incident_patient_age_group,
                        tgt.incident_patient_is_pregnant_flag = src.incident_patient_is_pregnant_flag,
                        tgt.incident_patient_pregnancy_gestation_period_event_d = src.incident_patient_pregnancy_gestation_period_event_d
                        ,
                        tgt.incident_patient_death_date = src.incident_patient_death_date,
                        tgt.incident_patient_autopsy_flag = src.incident_patient_autopsy_flag,
                        tgt.incident_patient_death_cause_reported_meddra_llt_d = src.incident_patient_death_cause_reported_meddra_llt_d
                        ,
                        tgt.incident_patient_death_cause_determined_meddra_llt_d = src.incident_patient_death_cause_determined_meddra_llt_d
                        ,
                        tgt.incident_patient_medcial_history_description = src.incident_patient_medcial_history_description,
                        tgt.incident_patient_medical_history_meddra_code = src.incident_patient_medical_history_meddra_code,
                        tgt.incident_patient_drug_history_reported_drug = src.incident_patient_drug_history_reported_drug,
                        tgt.incident_drug_reported_name_primary_d = src.incident_drug_reported_name_primary_d,
                        tgt.incident_drug_coded_title_d = src.incident_drug_coded_title_d,
                        tgt.incident_drug_coded_group_title_d = src.incident_drug_coded_group_title_d,
                        tgt.incident_drug_substance_name = src.incident_drug_substance_name,
                        tgt.incident_drug_substance_strength_value_d = src.incident_drug_substance_strength_value_d,
                        tgt.incident_drug_role = src.incident_drug_role,
                        tgt.incident_drug_blinding_status = src.incident_drug_blinding_status,
                        tgt.incident_drug_authorisation_id = src.incident_drug_authorisation_id,
                        tgt.incident_drug_authorisation_country = src.incident_drug_authorisation_country,
                        tgt.incident_drug_authorisation_holder = src.incident_drug_authorisation_holder,
                        tgt.incident_drug_pharm_form_description = src.incident_drug_pharm_form_description,
                        tgt.incident_drug_pharm_form_term_id = src.incident_drug_pharm_form_term_id,
                        tgt.incident_drug_dosage_roa_code_id = src.incident_drug_dosage_roa_code_id,
                        tgt.incident_drug_dosage_roa_textlisted = src.incident_drug_dosage_roa_textlisted,
                        tgt.incident_drug_dose_d = src.incident_drug_dose_d,
                        tgt.incident_drug_dose_interval_d = src.incident_drug_dose_interval_d,
                        tgt.incident_drug_batch_num = src.incident_drug_batch_num,
                        tgt.incident_drug_dosage_admin_start_end_date_d = src.incident_drug_dosage_admin_start_end_date_d,
                        tgt.incident_drug_administration_duration_d = src.incident_drug_administration_duration_d,
                        tgt.incident_drug_dose_description = src.incident_drug_dose_description,
                        tgt.incident_drug_dose_cumulative_d = src.incident_drug_dose_cumulative_d,
                        tgt.incident_drug_action_taken = src.incident_drug_action_taken,
                        tgt.incident_drug_additional_info_code = src.incident_drug_additional_info_code,
                        tgt.incident_drug_indication = src.incident_drug_indication,
                        tgt.incident_drug_indication_meddra_code = src.incident_drug_indication_meddra_code,
                        tgt.incident_drug_reported_name_other_suspect_d = src.incident_drug_reported_name_other_suspect_d,
                        tgt.incident_drug_coded_title_other_suspect_d = src.incident_drug_coded_title_other_suspect_d,
                        tgt.incident_drug_coded_title_conmeds_d = src.incident_drug_coded_title_conmeds_d,
                        tgt.incident_drug_coded_title_interacting_d = src.incident_drug_coded_title_interacting_d,
                        tgt.incident_drug_coded_title_notadmin_d = src.incident_drug_coded_title_notadmin_d,
                        tgt.incident_event_as_reported_d = src.incident_event_as_reported_d,
                        tgt.incident_event_meddra_soc_d = src.incident_event_meddra_soc_d,
                        tgt.incident_event_meddra_pt_d = src.incident_event_meddra_pt_d,
                        tgt.incident_event_meddra_llt_d = src.incident_event_meddra_llt_d,
                        tgt.fatal_lt_events_llt_d = src.fatal_lt_events_llt_d,
                        tgt.fatal_lt_events_pt_d = src.fatal_lt_events_pt_d,
                        tgt.event_seriousness_d1 = src.event_seriousness_d1,
                        tgt.event_seriousness_pt_d1 = src.event_seriousness_pt_d1,
                        tgt.events_serious_d1 = src.events_serious_d1,
                        tgt.event_serious_pt_d1 = src.event_serious_pt_d1,
                        tgt.events_nonserious_d1 = src.events_nonserious_d1,
                        tgt.event_nonserious_pt_d1 = src.event_nonserious_pt_d1,
                        tgt.incident_event_outcome_d = src.incident_event_outcome_d,
                        tgt.incident_event_start_date_d = src.incident_event_start_date_d,
                        tgt.incident_event_stop_date_d = src.incident_event_stop_date_d,
                        tgt.incident_event_intensity = src.incident_event_intensity,
                        tgt.incident_narrative = src.incident_narrative,
                        tgt.incident_sender_comments = src.incident_sender_comments,
                        tgt.keyword = src.keyword,
                        tgt.keyword_classification = src.keyword_classification,
                        tgt.incident_case_identifier_d = src.incident_case_identifier_d,
                        tgt.incident_linked_report = src.incident_linked_report,
                        tgt.incident_event_adjudication_result_d = src.incident_event_adjudication_result_d,
                            /* Commented, on hold due to HLP 11482
                            tgt.UDI_DI = src.UDI_DI,
                            tgt.DEV_CLASS_MDD = src.DEV_CLASS_MDD,
                            tgt.DEV_CLASS_IVDD = src.DEV_CLASS_IVDD,
                            tgt.DEV_CLASS_MDR = src.DEV_CLASS_MDR,
                            tgt.DEV_CLASS_IVDR = src.DEV_CLASS_IVDR,
                            tgt.DEV_TYPE = src.DEV_TYPE,
                            tgt.UDI_DI_BASIC = src.UDI_DI_BASIC,
                            tgt.NOMENCLATURE_CODE=src.NOMENCLATURE_CODE,
                            tgt.MODEL_NUM=src.MODEL_NUM,
                            tgt.SERIAL_NUM=src.SERIAL_NUM,
                            tgt.LOT_BATCH_NUM=src.LOT_BATCH_NUM,
                            tgt.DEV_MFR_DATE=src.DEV_MFR_DATE,
                            tgt.DEV_RETURNED_TO_MFR=src.DEV_RETURNED_TO_MFR,
                            tgt.IMPLANT_FACILITY_NAME=src.IMPLANT_FACILITY_NAME,
                            tgt.IMPLANTED_DATE_FROM=src.IMPLANTED_DATE_FROM,
                            tgt.BR_IMPLANT_SURGEON=src.BR_IMPLANT_SURGEON,
                            tgt.DEV_IMPLANT_REASON=src.DEV_IMPLANT_REASON,
                            tgt.EXPLANT_FACILITY_NAME=src.EXPLANT_FACILITY_NAME,
                            tgt.EXPLANTED_DATE_FROM=src.EXPLANTED_DATE_FROM,
                            tgt.BR_EXPLANT_SURGEON=src.BR_EXPLANT_SURGEON,
                            tgt.EXPLANT_INDICATION=src.EXPLANT_INDICATION,
                            tgt.IMPLANT_LEFTRIGHT=src.IMPLANT_LEFTRIGHT,
                            tgt.IMPLANT_FILLER=src.IMPLANT_FILLER,
                            tgt.IMPLANT_PROFILE=src.IMPLANT_PROFILE,
                            tgt.IMPLANT_VOLUME=src.IMPLANT_VOLUME,
                            tgt.INCISION_SITE=src.INCISION_SITE,
                            tgt.MUSCLE_PLACEMENT=src.MUSCLE_PLACEMENT,
                            tgt.CERTIFYING_AUTH=src.CERTIFYING_AUTH,
                            tgt.CERTIFYING_AUTH_NUM=src.CERTIFYING_AUTH_NUM,
                            tgt.NUM_PATIENTS_INVOLVED=src.NUM_PATIENTS_INVOLVED,
                            tgt.DEV_EVENT_DESC=src.DEV_EVENT_DESC,
                            tgt.PRELIM_ANALYSIS=src.PRELIM_ANALYSIS,
                            tgt.ROOT_CAUSES=src.ROOT_CAUSES,
                            tgt.CORRECTIVE_ACTION=src.CORRECTIVE_ACTION,
                            tgt.FINAL_COMMENTS_NARRATIVE=src.FINAL_COMMENTS_NARRATIVE,*/
                        tgt.annex_e = src.annex_e,
                        tgt.annex_f = src.annex_f,
                        tgt.annex_a = src.annex_a,
                        tgt.annex_g = src.annex_g,
                        tgt.incident_drug_whodd_code_primary = src.incident_drug_whodd_code_primary,
                        tgt.incident_drug_whodd_name_primary = src.incident_drug_whodd_name_primary,
                        tgt.incident_drug_whodd_prodtype_primary = src.incident_drug_whodd_product_code_primary,
                        tgt.incident_drug_whodd_atc_code_primary = src.atc_code,
                        tgt.incident_drug_whodd_atc_name_primary = src.atc_name,
                        tgt.incident_drug_whodd_suspects_d = src.incident_drug_whodd_name_primary1,
                        tgt.incident_drug_whodd_conmed_d = src.incident_drug_whodd_name_primary2,
                        tgt.incident_drug_whodd_interacting_d = src.incident_drug_whodd_name_primary3,
                        tgt.incident_drug_whodd_notadmin_d = src.incident_drug_whodd_name_primary4
                            --WHERE
                                --SRC.LAST_MODIFY_DT <> TGT.LAST_MODIFY_DT
                    when not matched then
                    insert (
                        tgt.incident_master_id,
                        tgt.master_orgentity_id,
                        tgt.master_title,
                        tgt.case_intake_id,
                        tgt.record_revision,
                        tgt.workflow,
                        tgt.revision_complete,
                        tgt.incident_sender_firstsender,
                        tgt.incident_sender_type,
                        tgt.incident_sender_organisation,
                        tgt.current_workflow_state,
                        tgt.assigned_group,
                        tgt.assigned_user,
                        tgt.incident_wf_task_due_date,
                        tgt.workflow_due_date,
                        tgt.incident_last_modified_date,
                        tgt.record_revision_deactivated,
                        tgt.incident_sender_nullification,
                        tgt.incident_sender_nullification_reason,
                        tgt.incident_priority,
                        tgt.incident_sender_unique_report_id,
                        tgt.incident_nonvalid_flag,
                        tgt.incident_company_number,
                        tgt.incident_sender_wwucid,
                        tgt.incident_report_type,
                        tgt.incident_latest_receipt_date,
                        tgt.incident_first_receipt_date,
                        tgt.record_createtime,
                        tgt.incident_record_created_by_user,
                        tgt.last_task_completed_user,
                        tgt.affiliate_incident_creation_date_d,
                        tgt.incident_expedited_report_criteriafulfilled,
                        tgt.incident_study_type,
                        tgt.incident_study_number,
                        tgt.incident_study_reg_number_d,
                        tgt.incident_study_arm,
                        tgt.incident_seriousness,
                        tgt.incident_seriousness_fatal_life_threatening_d,
                        tgt.incident_seriousness_d1,
                        tgt.incident_listedness_d,
                        tgt.incident_causality_assessment,
                        tgt.susar_d,
                        tgt.incident_event_medical_confirmation_d,
                        tgt.incident_event_country_occurred,
                        tgt.incident_reporter_country,
                        tgt.incident_reporter_qualification,
                        tgt.incident_reporter_organisation,
                        tgt.incident_reporter_hcp_reported,
                        tgt.incident_patient_full_name,
                        tgt.incident_patient_age,
                        tgt.incident_patient_age_unit,
                        tgt.incident_patient_gender,
                        tgt.incident_patient_investigation_id,
                        tgt.incident_patient_birth_date,
                        tgt.incident_patient_age_group,
                        tgt.incident_patient_is_pregnant_flag,
                        tgt.incident_patient_pregnancy_gestation_period_event_d,
                        tgt.incident_patient_death_date,
                        tgt.incident_patient_autopsy_flag,
                        tgt.incident_patient_death_cause_reported_meddra_llt_d,
                        tgt.incident_patient_death_cause_determined_meddra_llt_d,
                        tgt.incident_patient_medcial_history_description,
                        tgt.incident_patient_medical_history_meddra_code,
                        tgt.incident_patient_drug_history_reported_drug,
                        tgt.incident_drug_reported_name_primary_d,
                        tgt.incident_drug_coded_title_d,
                        tgt.incident_drug_coded_group_title_d,
                        tgt.incident_drug_substance_name,
                        tgt.incident_drug_substance_strength_value_d,
                        tgt.incident_drug_role,
                        tgt.incident_drug_blinding_status,
                        tgt.incident_drug_authorisation_id,
                        tgt.incident_drug_authorisation_country,
                        tgt.incident_drug_authorisation_holder,
                        tgt.incident_drug_pharm_form_description,
                        tgt.incident_drug_pharm_form_term_id,
                        tgt.incident_drug_dosage_roa_code_id,
                        tgt.incident_drug_dosage_roa_textlisted,
                        tgt.incident_drug_dose_d,
                        tgt.incident_drug_dose_interval_d,
                        tgt.incident_drug_batch_num,
                        tgt.incident_drug_dosage_admin_start_end_date_d,
                        tgt.incident_drug_administration_duration_d,
                        tgt.incident_drug_dose_description,
                        tgt.incident_drug_dose_cumulative_d,
                        tgt.incident_drug_action_taken,
                        tgt.incident_drug_additional_info_code,
                        tgt.incident_drug_indication,
                        tgt.incident_drug_indication_meddra_code,
                        tgt.incident_drug_reported_name_other_suspect_d,
                        tgt.incident_drug_coded_title_other_suspect_d,
                        tgt.incident_drug_coded_title_conmeds_d,
                        tgt.incident_drug_coded_title_interacting_d,
                        tgt.incident_drug_coded_title_notadmin_d,
                        tgt.incident_event_as_reported_d,
                        tgt.incident_event_meddra_soc_d,
                        tgt.incident_event_meddra_pt_d,
                        tgt.incident_event_meddra_llt_d,
                        tgt.fatal_lt_events_llt_d,
                        tgt.fatal_lt_events_pt_d,
                        tgt.event_seriousness_d1,
                        tgt.event_seriousness_pt_d1,
                        tgt.events_serious_d1,
                        tgt.event_serious_pt_d1,
                        tgt.events_nonserious_d1,
                        tgt.event_nonserious_pt_d1,
                        tgt.incident_event_outcome_d,
                        tgt.incident_event_start_date_d,
                        tgt.incident_event_stop_date_d,
                        tgt.incident_event_intensity,
                        tgt.incident_narrative,
                        tgt.incident_sender_comments,
                        tgt.keyword,
                        tgt.keyword_classification,
                        tgt.incident_case_identifier_d,
                        tgt.incident_linked_report,
                        tgt.incident_event_adjudication_result_d,
                            /* Commented, on hold due to HLP 11482
                            tgt.UDI_DI,
                            tgt.DEV_CLASS_MDD,
                            tgt.DEV_CLASS_IVDD,
                            tgt.DEV_CLASS_MDR,
                            tgt.DEV_CLASS_IVDR,
                            tgt.DEV_TYPE,
                            tgt.UDI_DI_BASIC,
                            tgt.NOMENCLATURE_CODE,
                            tgt.MODEL_NUM,
                            tgt.SERIAL_NUM,
                            tgt.LOT_BATCH_NUM,
                            tgt.DEV_MFR_DATE,
                            tgt.DEV_RETURNED_TO_MFR,
                            tgt.IMPLANT_FACILITY_NAME,
                            tgt.IMPLANTED_DATE_FROM,
                            tgt.BR_IMPLANT_SURGEON,
                            tgt.DEV_IMPLANT_REASON,
                            tgt.EXPLANT_FACILITY_NAME,
                            tgt.EXPLANTED_DATE_FROM,
                            tgt.BR_EXPLANT_SURGEON,
                            tgt.EXPLANT_INDICATION,
                            tgt.IMPLANT_LEFTRIGHT,
                            tgt.IMPLANT_FILLER,
                            tgt.IMPLANT_PROFILE,
                            tgt.IMPLANT_VOLUME,
                            tgt.INCISION_SITE,
                            tgt.MUSCLE_PLACEMENT,
                            tgt.CERTIFYING_AUTH,
                            tgt.CERTIFYING_AUTH_NUM,
                            tgt.NUM_PATIENTS_INVOLVED,
                            tgt.DEV_EVENT_DESC,
                            tgt.PRELIM_ANALYSIS,
                            tgt.ROOT_CAUSES,
                            tgt.CORRECTIVE_ACTION,
                            tgt.FINAL_COMMENTS_NARRATIVE, */
                        tgt.annex_e,
                        tgt.annex_f,
                        tgt.annex_a,
                        tgt.annex_g,
                        tgt.entity_id,
                        tgt.incident_drug_whodd_code_primary,
                        tgt.incident_drug_whodd_name_primary,
                        tgt.incident_drug_whodd_prodtype_primary,
                        tgt.incident_drug_whodd_atc_code_primary,
                        tgt.incident_drug_whodd_atc_name_primary,
                        tgt.incident_drug_whodd_suspects_d,
                        tgt.incident_drug_whodd_conmed_d,
                        tgt.incident_drug_whodd_interacting_d,
                        tgt.incident_drug_whodd_notadmin_d )
                    values
                        ( src.incident_master_id,
                          src.master_orgentity_id,
                          src.master_title,
                          src.case_intake_id,
                          src.record_revision,
                          src.workflow,
                          src.revision_complete,
                          src.incident_sender_firstsender,
                          src.incident_sender_type,
                          src.incident_sender_organisation,
                          src.current_workflow_state,
                          src.assigned_group,
                          src.assigned_user,
                          src.incident_wf_task_due_date,
                          src.workflow_due_date,
                          src.incident_last_modified_date,
                          src.record_revision_deactivated,
                          src.incident_sender_nullification,
                          src.incident_sender_nullification_reason,
                          src.incident_priority,
                          src.incident_sender_unique_report_id,
                          src.incident_nonvalid_flag,
                          src.incident_company_number,
                          src.incident_sender_wwucid,
                          src.incident_report_type,
                          src.incident_latest_receipt_date,
                          src.incident_first_receipt_date,
                          src.record_createtime,
                          src.incident_record_created_by_user,
                          src.last_task_completed_user,
                          src.affiliate_incident_creation_date_d,
                          src.incident_expedited_report_criteriafulfilled,
                          src.incident_study_type,
                          src.incident_study_number,
                          src.incident_study_reg_number_d,
                          src.incident_study_arm,
                          src.incident_seriousness,
                          src.incident_seriousness_fatal_life_threatening_d,
                          src.incident_seriousness_d1,
                          src.incident_listedness_d,
                          src.incident_causality_assessment,
                          src.susar_d,
                          src.incident_event_medical_confirmation_d,
                          src.incident_event_country_occurred,
                          src.incident_reporter_country,
                          src.incident_reporter_qualification,
                          src.incident_reporter_organisation,
                          src.incident_reporter_hcp_reported,
                          src.incident_patient_full_name,
                          src.incident_patient_age,
                          src.incident_patient_age_unit,
                          src.incident_patient_gender,
                          src.incident_patient_investigation_id,
                          src.incident_patient_birth_date,
                          src.incident_patient_age_group,
                          src.incident_patient_is_pregnant_flag,
                          src.incident_patient_pregnancy_gestation_period_event_d,
                          src.incident_patient_death_date,
                          src.incident_patient_autopsy_flag,
                          src.incident_patient_death_cause_reported_meddra_llt_d,
                          src.incident_patient_death_cause_determined_meddra_llt_d,
                          src.incident_patient_medcial_history_description,
                          src.incident_patient_medical_history_meddra_code,
                          src.incident_patient_drug_history_reported_drug,
                          src.incident_drug_reported_name_primary_d,
                          src.incident_drug_coded_title_d,
                          src.incident_drug_coded_group_title_d,
                          src.incident_drug_substance_name,
                          src.incident_drug_substance_strength_value_d,
                          src.incident_drug_role,
                          src.incident_drug_blinding_status,
                          src.incident_drug_authorisation_id,
                          src.incident_drug_authorisation_country,
                          src.incident_drug_authorisation_holder,
                          src.incident_drug_pharm_form_description,
                          src.incident_drug_pharm_form_term_id,
                          src.incident_drug_dosage_roa_code_id,
                          src.incident_drug_dosage_roa_textlisted,
                          src.incident_drug_dose_d,
                          src.incident_drug_dose_interval_d,
                          src.incident_drug_batch_num,
                          src.incident_drug_dosage_admin_start_end_date_d,
                          src.incident_drug_administration_duration_d,
                          src.incident_drug_dose_description,
                          src.incident_drug_dose_cumulative_d,
                          src.incident_drug_action_taken,
                          src.incident_drug_additional_info_code,
                          src.incident_drug_indication,
                          src.incident_drug_indication_meddra_code,
                          src.incident_drug_reported_name_other_suspect_d,
                          src.incident_drug_coded_title_other_suspect_d,
                          src.incident_drug_coded_title_conmeds_d,
                          src.incident_drug_coded_title_interacting_d,
                          src.incident_drug_coded_title_notadmin_d,
                          src.incident_event_as_reported_d,
                          src.incident_event_meddra_soc_d,
                          src.incident_event_meddra_pt_d,
                          src.incident_event_meddra_llt_d,
                          src.fatal_lt_events_llt_d,
                          src.fatal_lt_events_pt_d,
                          src.event_seriousness_d1,
                          src.event_seriousness_pt_d1,
                          src.events_serious_d1,
                          src.event_serious_pt_d1,
                          src.events_nonserious_d1,
                          src.event_nonserious_pt_d1,
                          src.incident_event_outcome_d,
                          src.incident_event_start_date_d,
                          src.incident_event_stop_date_d,
                          src.incident_event_intensity,
                          src.incident_narrative,
                          src.incident_sender_comments,
                          src.keyword,
                          src.keyword_classification,
                          src.incident_case_identifier_d,
                          src.incident_linked_report,
                          src.incident_event_adjudication_result_d,
                              /* Commented, on hold due to HLP 11482
                              src.UDI_DI,
                              src.DEV_CLASS_MDD,
                              src.DEV_CLASS_IVDD,
                              src.DEV_CLASS_MDR,
                              src.DEV_CLASS_IVDR,
                              src.DEV_TYPE,
                              src.UDI_DI_BASIC,
                              src.NOMENCLATURE_CODE,
                              src.MODEL_NUM,
                              src.SERIAL_NUM,
                              src.LOT_BATCH_NUM,
                              src.DEV_MFR_DATE,
                              src.DEV_RETURNED_TO_MFR,
                              src.IMPLANT_FACILITY_NAME,
                              src.IMPLANTED_DATE_FROM,
                              src.BR_IMPLANT_SURGEON,
                              src.DEV_IMPLANT_REASON,
                              src.EXPLANT_FACILITY_NAME,
                              src.EXPLANTED_DATE_FROM,
                              src.BR_EXPLANT_SURGEON,
                              src.EXPLANT_INDICATION,
                              src.IMPLANT_LEFTRIGHT,
                              src.IMPLANT_FILLER,
                              src.IMPLANT_PROFILE,
                              src.IMPLANT_VOLUME,
                              src.INCISION_SITE,
                              src.MUSCLE_PLACEMENT,
                              src.CERTIFYING_AUTH,
                              src.CERTIFYING_AUTH_NUM,
                              src.NUM_PATIENTS_INVOLVED,
                              src.DEV_EVENT_DESC,
                              src.PRELIM_ANALYSIS,
                              src.ROOT_CAUSES,
                              src.CORRECTIVE_ACTION,
                              src.FINAL_COMMENTS_NARRATIVE, */
                          src.annex_e,
                          src.annex_f,
                          src.annex_a,
                          src.annex_g,
                          src.entity_id,
                          src.incident_drug_whodd_code_primary,
                          src.incident_drug_whodd_name_primary,
                          src.incident_drug_whodd_product_code_primary,
                          src.atc_code,
                          src.atc_name,
                          src.incident_drug_whodd_name_primary1,
                          src.incident_drug_whodd_name_primary2,
                          src.incident_drug_whodd_name_primary3,
                          src.incident_drug_whodd_name_primary4 );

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

            /***********************END OF MERGE************/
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

end pkg_mart_case_per_line_import;
/

