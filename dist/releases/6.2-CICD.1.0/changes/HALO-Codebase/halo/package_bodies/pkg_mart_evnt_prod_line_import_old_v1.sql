-- liquibase formatted sql
-- changeset HALO:1764246400951 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_evnt_prod_line_import_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_evnt_prod_line_import_old_v1.sql:null:0366fa66cb76abaac10b25678300c510a8f7449a:create

create or replace package body halo.pkg_mart_evnt_prod_line_import_old_v1 as

    procedure proc_incr_load is
/******************************************************************************
   NAME:       proc_incr_load
   PURPOSE:    ETL Procedure for data refresh in Product table ICSR_EVENT_PRODUCT_LINE
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   5.0        2025/05/29  UKS     1.HLP-13254 Added new columns for African Union
                                    1)INCIDENT_DRUG_WHODD_CODE   
                                    2)INCIDENT_DRUG_WHODD_NAME    
                                    3)INCIDENT_DRUG_WHODD_PRODTYPE       
                                    4)INCIDENT_DRUG_WHODD_ATC_CODE       
                                    5)INCIDENT_DRUG_WHODD_ATC_NAME 
   4.0        2025/01/24  HB      1.HLP-11396 Added new column incident_event_adjudication_result_d
   3.0        2025/01/13  HB      1.HLP-10961 Updated the logic for case_intake_id column pass master_id insted of linked_master_id
   2.0        2025/01/13  UKS     1.HLP-11087: modified logic for columns
                                        1)PRODUCT_NAME_CODED_CONMED
                                        2)PRODUCT_NAME_CODED_INTERACTING
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        v_db_object     varchar2(4000) := 'PKG_MART_EVNT_PROD_LINE_IMPORT.PROC_INCR_LOAD';
        type master_data_type is record (
                master_id halo.gom_process_master.master_id%type,
                revision  halo.gom_process_master.revision%type,
                entity_id halo.gom_process_master.entity_id%type
        );
        type master_list is
            table of master_data_type;
        fetch_size      number;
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
        cursor master_id_list (
            p_entity_id number
        ) is
        select
            master_id,
            revision,
            entity_id
        from
            halo.dimension_refresh
        where
            master_coreprocess = 1;
--            AND last_modified_date >= v_last_run;
    begin
        gom_set_session_tz;
        for enty_data in (
            select
                entity_id
            from
                halo.gom_halo_all_entity_ids
        ) loop
      -- Set context. This ensures that data are pulled for a specific entity
            halo_ctx.set_context(
                p_name  => 'halo_entity_id',
                p_value => enty_data.entity_id
            );
            fetch_size := 0;
            v_last_run := null;
            v_current_run := null;
            begin
                select
                    to_number(value)
                into fetch_size
                from
                    halo.dimension_configuration
                where
                        upper(parameter) = 'ICSR_DATA_FETCH_LMT'
                    and entity_id = 1;

            exception
                when others then
                    proc_mart_error_log('ERROR WHILE FETCHING FETCH SIZE FROM dimension_configuration TABLE '
                                        || ' '
                                        || sqlerrm
                                        || ' '
                                        || sqlcode
                                        || ' '
                                        || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);

                    return;
            end;

--            BEGIN
--                SELECT
--                    TO_TIMESTAMP(value)
--                INTO v_last_run
--                FROM
--                    halo.dimension_configuration
--                WHERE
--                        parameter = 'EVENT_PROD_LAST_RUN'
--                    AND entity_id = enty_data.entity_id;
--
--            EXCEPTION
--                WHEN no_data_found THEN
--                    INSERT INTO halo.dimension_configuration (
--                        parameter,
--                        value,
--                        entity_id
--                    ) VALUES (
--                        'EVENT_PROD_LAST_RUN',
--                        to_char((current_timestamp - INTERVAL '10' YEAR), 'DD-MM-YY HH24:MI:SS'),
--                        enty_data.entity_id
--                    ) RETURNING current_timestamp - INTERVAL '10' YEAR INTO v_last_run;
--
--                WHEN OTHERS THEN
--                    proc_mart_error_log('ERROR WHILE FETCHING LAST RUN DATE FROM dimension_configuration TABLE '
--                                                                       || ' '
--                                                                       || sqlerrm
--                                                                       || ' '
--                                                                       || sqlcode
--                                                                       || ' '
--                                                                       || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id
--                                                                       );
--
--                    RETURN;
--            END;
--    --SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
--            BEGIN
--                SELECT
----                    TO_TIMESTAMP(to_char(systimestamp, 'DD-MM-YY HH:MI:SS AM'))
----TO_TIMESTAMP(to_char(systimestamp, 'DD-MON-RR HH.MI.SSXFF AM'))
----TO_TIMESTAMP(to_char(systimestamp, 'DD-MM-YY HH:MI:SS AM'))
--systimestamp
--                INTO v_current_run
--                FROM
--                    dual;
--
--            EXCEPTION
--                WHEN OTHERS THEN
--                    proc_mart_error_log('ERROR WHILE FETCHING CURRENT DATE '
--                                                                       || ' '
--                                                                       || sqlerrm
--                                                                       || ' '
--                                                                       || sqlcode
--                                                                       || ' '
--                                                                       || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id
--                                                                       );
--
--                    RETURN;
--            END;
    /***********************START OF MERGE************/
            proc_mart_activity_log('ACTIVITY STATUS : START INCREMENTAL for ' || v_db_object, enty_data.entity_id);
            open master_id_list(enty_data.entity_id);
            loop
                fetch master_id_list
                bulk collect into v_master_list limit fetch_size;
       -- EXIT WHEN MASTER_ID_LIST%NOTFOUND;
                exit when v_master_list.count = 0;
                begin
                    forall indx in v_master_list.first..v_master_list.last save exceptions
                        merge into halo.icsr_event_product_line tgt
                        using (
                            with wdd as (
                                select
                                    wcf.whodd_c_version_id,
                                    wcf.drug_record_num,
                                    wcf.drug_code_l2,
                                    wcf.drug_code_l3,
                                    wcf.drug_code_l4,
                                    wcf.drug_code_l5,
                                    wcf.drug_name,
                                    wcf.atc_names,
                                    wcf.product_type,
                                    (
                                        select  
--     *
                                            wcpt.prd_text
                                        from
                                            halo.whodd_c_prod_type wcpt
                                        where
                                                wcf.whodd_c_version_id = wcpt.whodd_c_version_id
                                            and wcf.language_code = wcpt.language_code
                                            and wcpt.language_code = 'EN'
                                            and wcpt.prd_type_id = wcf.product_type
                                            and rownum <= 1
                                    ) as product_type_code,
                                    wcf.language_code,
                                    wcv.short_version
                                from
                                         halo.whodd_c_full wcf
                                    join halo.whodd_c_version wcv on wcf.whodd_c_version_id = wcv.whodd_c_version_id
                                                                     and wcf.language_code = wcv.language_code
                                                                     and wcf.language_code = 'EN'
                            )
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
                                to_char(workflow_due_date, 'DD-MON-YYYY HH24:MM:SS')           as workflow_due_date,
                                to_char(workflow_completion_date, 'DD-MON-YYYY HH24:MM:SS')    as workflow_completion_date,
                                to_char(incident_wf_task_due_date, 'DD-MON-YYYY HH24:MM:SS')   as incident_wf_task_due_date,
                                to_char(incident_last_modified_date, 'DD-MON-YYYY HH24:MM:SS') as incident_last_modified_date,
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
                                to_char(record_createtime, 'DD-MON-YYYY HH24:MM:SS')           as record_createtime,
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
                                incident_listedness_d1                                         as incident_listedness_d,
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
--                                prod_name_from_coded_frm,
                                incident_drug_coded_name_mpid,
                                incident_drug_coded_name,
                                product_group_name,
                                incident_drug_substance_name,
                                (
                                    select
--gpm.master_title
                                        listagg(distinct gpm.master_title, '; ' on overflow truncate)
                                    from
                                             halo.gom_e2br3_g_k_2_3_r rs
                                        join halo.map_icsr_substance_term       m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                                        join halo.mpd_substance                 s on m.mpd_substance_id = s.mpd_substance_id
                                        join halo.mpd_substance_group_substance mgss on s.mpd_substance_id = mgss.mpd_substance_id
                                        join halo.mpd_substance_group           mgs on mgss.mpd_substance_group_id = mgs.mpd_substance_group_id
                                        join halo.gom_process_master            gpm on mgs.master_id = gpm.master_id
                                                                            and mgs.revision = gpm.revision
                                    where
                                        rs.g_k_2_3_r_1 in
--832580;
                                         (
                                            select
                                                regexp_substr(incident_drug_substance_name, '[^;]+', 1, level)
                                            from
                                                dual
                                            connect by
                                                regexp_substr(incident_drug_substance_name, '[^;]+', 1, level) is not null
                                        )
                                )                                                              incident_drug_substance_group_name,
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
--                                CASE
--                                    WHEN incident_event_seriousness_d = 'Y'
--                                         AND incident_drug_event_assessment_result_worsecase_d = 'Reasonable possibility'
--                                         AND incident_drug_event_listedness_primary IN ( 'UNLISTED', 'UNKNOWN' ) THEN
--                                        'SUSAR'
--                                    ELSE
--                                        'Non-SUSAR'
--                                END
                                case
                                    when incident_seriousness = 'Yes'
                                         and nvl((
                                        select
                                            min(nvl(lv.lv_charval1, 1))
                                        from
                                            halo.gom_lv            lv,
                                            halo.gom_e2br3_g_k_9_i gegk9i_i
                                        where
                                                gegk9i_i.master_id = incident_master_id
                                            and gegk9i_i.revision = record_revision
                                            and gegk9i_i.entity_id = a.entity_id
                                            and lv.lv_refid = 524
                                            and lv.lv_charval2 = gegk9i_i.g_k_9_i_2_r_3
                                    ),
                                                 1) in ( 1, null )
                                         and incident_listedness_d1 in ( 'UNLISTED', 'UNKNOWN' ) then
                                        'SUSAR'
                                    else
                                        'Non-SUSAR'
                                end                                                            as susar_d,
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
                                substr(prod_name_type,
                                       1,
                                       instr(prod_name_type, '@') - 1)                         as incident_drug_whodd_name,
                                substr(prod_name_type,
                                       instr(prod_name_type, '@') + 1)                         as incident_drug_whodd_prodtype,
                                atc_code,
                                atc_name
                            from
                                (
                                    select
                                        gpm.master_id                                                                      as incident_master_id
                                        ,
                                        gpm.entity_id                                                                      as entity_id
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
                                        )                                                                                  as master_orgentity_id
                                        ,
                                        (
                                            select
                                                listagg(distinct gpml.master_id, '; ' on overflow truncate '...' without count) within
                                                group(  --change as per v5.0
                                                order by
                                                    gpml.linked_master_id
                                                )
                                            from
                                                halo.gom_process_master_linked_records gpml
                                            where
                                                    gpml.linked_master_id = gpm.master_id --gpml.master_id = gpm.master_id -  HLP 10961
                                                and gpml.revision = gpm.revision
                                                and gpml.entity_id = gpm.entity_id
--            AND gpml.link_type_id in (2,3)
                                                and exists (
                                                    select
                                                        gl.lv_numval1
                                                    from
                                                        halo.gom_lv gl
                                                    where
                                                            gl.lv_refid = 111
                                                        and ( upper(lv_charval1) like '%FOLLOW-UP CASE%'
                                                              or upper(lv_charval1) like '%DUPLICATE CASE%' )
                                                        and gl.lv_numval1 = gpml.link_type_id
                                                )
                                                and exists (
                                                    select
                                                        gpm1.master_id
                                                    from
                                                        halo.gom_process_master gpm1
                                                    where
                                                            gpm1.master_coreprocess = 1
                                                        and gpm1.master_id = gpml.linked_master_id
                                                )
                                        )                                                                                  as case_intake_id
                                        , --Changed as per v4.0
                                        gpm.revision                                                                       as record_revision
                                        ,
                                        (
                                            select
                                                gwf1.wf_name
                                            from
                                                halo.gom_wf gwf1
                                            where
                                                gwf1.wf_id = gpm.master_wf_id
--                                                AND gwf1.entity_id = gpm.entity_id
                                        )                                                                                  as workflow
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 503
                                                and lk.lv_numval1 = gec.c_1_8_2
                                        )                                                                                  as incident_sender_firstsender
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 505
                                                and lk.lv_numval1 = gec.c_3_1
                                        )                                                                                  as incident_sender_type
                                        ,
                                        gec.c_3_2                                                                          as incident_sender_organisation
                                        ,
                                        decode(gpm.master_workflow_complete, 0, 'No', 'Yes')                               as revision_complete
                                        ,
                                        decode(gpm.master_approved_revision, 1, 'Y', 'N')                                  as latest_completed_revision
                                        ,
                                        decode(gpm.current_revision, 1, 'Y', 'N')                                          as latest_revision
                                        ,
                                        case
                                            when gwti.wf_task_instance_completed = 0 then
                                                (
                                                    select
                                                        gwt.wf_task_name
                                                    from
                                                        halo.gom_wf_tasks gwt
                                                    where
                                                        gwt.wf_task_id = gwti.wf_task_instance_taskid
                    --AND gwt.entity_id = gpm.entity_id
                                                )
                                            else
                                                'COMPLETED'
                                        end                                                                                as current_workflow_state
                                        ,
                                        gpm.master_user_id                                                                 as assigned_user
                                        ,
                                        gpm.master_duedate                                                                 as workflow_due_date
                                        ,
                                        decode(gpm.master_workflow_complete, 1, gwti.wf_task_instance_completedtime, null) as workflow_completion_date
                                        , --Added as per v4.0
                                        gwti.wf_task_instance_dueby                                                        as incident_wf_task_due_date
                                        ,
--    (
--        SELECT
--            gwt.last_modified_date
--        FROM
--            halo.gom_wf_tasks gwt
--        WHERE
--                gwt.wf_task_id = gwti.wf_task_instance_taskid
--            AND gwt.entity_id = gpm.entity_id
--    )
                                        gpm.last_modified_date                                                             as incident_last_modified_date
                                        ,
                                        case
                                            when gpm.master_deactivated = 1 then
                                                'Yes'
                                            else
                                                'No'
                                        end                                                                                as record_revision_deactivated
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 504
                                                and lk.lv_numval1 = gec.c_1_11_1
                                        )                                                                                  as incident_sender_nullification
                                        ,
                                        gec.c_1_11_2                                                                       as incident_sender_nullification_reason
                                        ,
                                        gpm.master_priority                                                                as incident_priority
                                        ,
                                        gec.c_1_1                                                                          as incident_sender_unique_report_id
                                        ,
                                        decode(invalid_case, 1, 'Yes', 'No')                                               as incident_nonvalid_flag
                                        ,
                                        gpm.source_system_ref                                                              as incident_companysource_number
                                        ,
                                        gec.c_1_8_1                                                                        as incident_sender_wwucid
                                        ,
                                        (
                                            select
                                                glv.lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    glv.lv_refid = 500
                                                and glv.lv_numval1 = gec.c_1_3
                                        )                                                                                  as incident_report_type
                                        ,
--            gec.c_1_5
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
                                        end                                                                                as incident_latest_receipt_date
                                        ,
--            gec.c_1_4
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
                                        end                                                                                as incident_first_receipt_date
                                        ,
                                        gpm.master_createtime                                                              as record_createtime
                                        ,
                                        gpm.master_created_by                                                              as incident_record_created_by_user
                                        ,
                                        gwti.wf_task_instance_login_user_id                                                as last_task_completed_user
                                        , --Added as per v4.0
                ---
                                        case
                                            when gpm.master_wf_id != 901 then
                                                to_char(gec.c_1_2, 'DD-MON-YYYY HH24:MM:SS')
                                            else
                                                (
                                                    select
--                    MAX(gme2c.c_1_2)

                                                        listagg(distinct to_char(gme2c.c_1_2, 'DD-MON-YYYY HH24:MM:SS'),
                                                                         '; ') within group(
                                                        order by
                                                            gme2c.master_id
                                                        )
                                                    from
                                                        halo.gom_process_master_linked_records gpml
                                                        left join halo.gom_e2br3_c                       gme2c on gpml.linked_master_id = gme2c.master_id
                                                    where
                                                            gpml.master_id = gpm.master_id
                                                        and gpml.revision = gpm.revision
                                                        and gpml.entity_id = gpm.entity_id
                                                        and exists (
                                                            select
                                                                gl.lv_numval1
                                                            from
                                                                halo.gom_lv gl
                                                            where
                                                                    gl.lv_refid = 111
                                                                and ( upper(lv_charval1) like '%FOLLOW-UP CASE%'
                                                                      or upper(lv_charval1) like '%DUPLICATE CASE%' )
                                                                and gl.lv_numval1 = gpml.link_type_id
                                                        )
                                                        and exists (
                                                            select
                                                                gpm1.master_id
                                                            from
                                                                halo.gom_process_master gpm1
                                                            where
                                                                    gpm1.master_coreprocess = 1
                                                                and gpm1.master_id = gpml.linked_master_id
                                                                and gpm1.entity_id = gpml.entity_id
                                                        )
                                                )
                                        end                                                                                as affiliate_incident_creation_date_d
                                        ,
                                        (
                                            select
                    --gec_i.c_5_4
                                                glv.lv_charval1
                                            from
                                                halo.gom_e2br3_c gec_i,
                                                halo.gom_lv      glv
                                            where
                                                    glv.lv_refid = 506
                                                and glv.lv_numval1 = gec_i.c_5_4
                                                and gec_i.master_id = gpm.master_id
                                                and gec_i.revision = gpm.revision
                                                and gec_i.entity_id = gpm.entity_id
                                        )                                                                                  as incident_study_type
                                        ,
                                        gec.c_5_3                                                                          as incident_study_number
                                        ,
                                        (
                                            select
                                                listagg(c_5_1_r_2
                                                        || ': '
                                                        || c_5_1_r_1, '; ' on overflow truncate '...' without count) within group(      --change as per v5.0
                                                order by
                                                    gec51r.id
                                                )
                                            from
                                                halo.gom_e2br3_c_5_1_r gec51r
                                            where
                                                    gec51r.master_id = gpm.master_id
                                                and gec51r.revision = gpm.revision
                                                and gec51r.c_5_1_r_1 is not null
                                                and gec51r.entity_id = gpm.entity_id
                                            group by
                                                gec51r.master_id,
                                                gec51r.revision
                                        )                                                                                  as incident_study_reg_number_d
                                        ,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    lv_refid = 102573
                                                and lv_numval1 = gec.study_arm
                                        )                                                                                  as incident_study_arm
                                        ,
                                        decode(geh.case_ser_calculated, 'Serious', 'Yes', 'No')                            as incident_seriousness
                                        , --Changed as per v4.0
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
                                        end                                                                                as incident_seriousness_fatal_or_lt
                                        ,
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
                                        )                                                                                  as incident_seriousness_d1
                                        ,
                                        decode(
                                            nvl((
                                                select
                                                    max(
                                                        case
                                                            when gegk9i_i.g_k_9_i_2_r_listedness = '3' then
                                                                0
                                                            when gegk9i_i.g_k_9_i_2_r_listedness = '2' then
                                                                1
                                                            when gegk9i_i.g_k_9_i_2_r_listedness = '1' then
                                                                2
                                                        end
                                                    )
                                                from
                                                    halo.gom_e2br3_g_k_9_i gegk9i_i
                                                where
                                                        gegk9i_i.master_id = gpm.master_id
                                                    and gegk9i_i.revision = gpm.revision
                                                    and gegk9i_i.entity_id = gpm.entity_id
--                    AND gegk9i_i.product_id = ge23gk.id
--                    AND gegk9i_i.event_id = gec_iv.id
                                            ),
                                                0),
                                            2,
                                            'LISTED',
                                            1,
                                            'UNLISTED',
                                            'UNKNOWN'
                                        )                                                                                  as incident_listedness_d
                                        ,
                                               --------------------HLP 10970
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
                                        )                                                                                  as incident_listedness_d1
                                        ,
                                               --------------------
                                        gec.causality_assessment                                                           as incident_causality_assessment
                                        ,
                                        decode(
                                            nvl((
                                                select
                                                    max(
                                                        case
                                                            when upper(gec_iv1.e_i_8) = 'TRUE' then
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
                                            1,
                                            'Yes',
                                            'No'
                                        )                                                                                  as incident_event_medical_confirmation
                                        ,
                                        (
                                            select
                                                glv.lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    glv.lv_charval2 = gec_iv.e_i_9
                                                and glv.lv_refid = 1
                                        )                                                                                  as incident_event_country_occurred
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_e2br3_c_2_r gec2r_i,
                                                halo.gom_lv          lk
                                            where
                                                    gec2r_i.master_id = gpm.master_id
                                                and gec2r_i.revision = gpm.revision
                                                and gec2r_i.c_2_r_3 = lk.lv_charval2
                                                and lk.lv_refid = 1
                                                and nvl(gec2r_i.c_2_r_5, 0) = 1
                                                and rownum <= 1
                                                and gec2r_i.entity_id = gpm.entity_id
                                        )                                                                                  as incident_reporter_country
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_e2br3_c_2_r gec2r_i,
                                                halo.gom_lv          lk
                                            where
                                                    gec2r_i.master_id = gpm.master_id
                                                and gec2r_i.revision = gpm.revision
                                                and gec2r_i.c_2_r_4 = to_char(lk.lv_numval1)
                                                and lk.lv_refid = 507
                                                and nvl(gec2r_i.c_2_r_5, 0) = 1
                                                and rownum <= 1
                                                and gec2r_i.entity_id = gpm.entity_id
                                        )                                                                                  as incident_reporter_qualification
                                        ,
                                        ge2c2r.c_2_r_2_1                                                                   as incident_reporter_organisation
                                        ,
                                        decode(gec.hcpreported, 0, 'NO', 1, 'YES',
                                               2, 'NA', 3, 'UNKNOWN', null)                                                as incident_reporter_hcp_reported
                                               ,
                                        case
                                            when c_2_r_1_2 is null
                                                 or c_2_r_1_4 is null then
                                                'Unk'
                                            else
                                                c_2_r_1_2
                                                || ' '
                                                || c_2_r_1_4
                                        end                                                                                as reporter_name
                                        , --Added as per v4.0
                                        ge2b3d.d_1                                                                         as incident_patient_full_name
                                        ,
                                        ge2b3d.d_2_2a                                                                      as incident_patient_age
                                        ,
                                        (
                                            select
                                                lk.lv_charval2
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 516
                                                and to_char(lk.lv_charval1) = ge2b3d.d_2_2b
                                        )                                                                                  as incident_patient_age_unit
                                        ,
--                                        (
--                                            SELECT
--                                                lk.lv_charval1
--                                            FROM
--                                                halo.gom_lv lk
--                                            WHERE
--                                                    lk.lv_refid = 511
--                                                AND to_char(lk.lv_numval1) = ge2b3d.d_5
--                                        )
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
                                        )                                                                                  as incident_patient_gender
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
                                                            to_char(to_date(ge2b3d.d_2_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                            )
                                                        when length(ge2b3d.d_2_1) = 6  then
                                                            to_char(to_date(ge2b3d.d_2_1, 'YYYYMM'), 'MON-YYYY')
                                                        when length(ge2b3d.d_2_1) = 4  then
                                                            to_char(to_date(ge2b3d.d_2_1, 'YYYY'), 'YYYY')
                                                    end
                                            else
                                                null
                                        end                                                                                as incident_patient_birth_date
                                        ,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 510
                                                and lk.lv_numval1 = ge2b3d.d_2_3
                                        )                                                                                  as incident_patient_age_group
                                        ,
                                        ge2b3d.d_1_1_4                                                                     as incident_patient_investigation_id
                                        ,
                                        decode(ge2b3d.is_pregnant, 1, 'Yes', 0, 'No',
                                               null)                                                                       as incident_patient_is_prgnnt_flag
                                               ,
                                        case
                                            when upper(ge2b3d.d_9_1) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                          'NASK', 'NINF', 'PINF' ) then
                                                ge2b3d.d_9_1
                                            when regexp_like ( ge2b3d.d_9_1,
                                                               '^[[:digit:]]+$' ) then
                                                    case
                                                        when length(ge2b3d.d_9_1) = 8  then
                                                            to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                        when length(ge2b3d.d_9_1) = 14 then
                                                            to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                            )
                                                        when length(ge2b3d.d_9_1) = 6  then
                                                            to_char(to_date(ge2b3d.d_9_1, 'YYYYMM'), 'MON-YYYY')
                                                        when length(ge2b3d.d_9_1) = 4  then
                                                            to_char(to_date(ge2b3d.d_9_1, 'YYYY'), 'YYYY')
                                                    end
                                            else
                                                null
                                        end                                                                                as incident_patient_death_date
                                        ,
--                                        decode((
--                                            SELECT
--                                                lv_charval2
--                                            FROM
--                                                halo.gom_lv lk
--                                            WHERE
--                                                    lk.lv_refid = 502
--                                                AND lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
--                                        ),
--                                               'Yes',
--                                               'Yes',
--                                               'No',
--                                               'No',
--                                               'Unk')
                                        (
                                            select
                                                lv_charval2
                                            from
                                                halo.gom_lv lk
                                            where
                                                lk.lv_refid in ( 502, 501 )
                                                and lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
                                        )                                                                                  as incident_patient_autopsy_flag
                                        ,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(   --change as per v5.0
                                                order by
                                                    gec92r.id
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_d_9_2_r     gec92r
                                            where
                                                    gec92r.master_id = gpm.master_id
                                                and gec92r.revision = gpm.revision
                                                and gec92r.entity_id = gpm.entity_id
                                                and mllt.llt_code = gec92r.d_9_2_r_1b
                                                and mllt.meddra_version = gec92r.d_9_2_r_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gec92r.master_id,
                                                gec92r.revision
                                        )                                                                                  as incident_patient_death_cause_reported_meddra_code_llt
                                        ,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(  --change as per v5.0
                                                order by
                                                    gec94r.id
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_d_9_4_r     gec94r
                                            where
                                                    gec94r.master_id = gpm.master_id
                                                and gec94r.revision = gpm.revision
                                                and gec94r.entity_id = gpm.entity_id
                                                and mllt.llt_code = gec94r.d_9_4_r_1b
                                                and mllt.meddra_version = gec94r.d_9_4_r_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gec94r.master_id,
                                                gec94r.revision
                                        )                                                                                  as incident_patient_death_cause_determined_meddra_code_llt
                                        , --recheck
                                        ge2b3d.d_7_2                                                                       as incident_patient_medcial_history_description
                                        ,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(  --change as per v5.0
                                                order by
                                                    ged71r_i.id
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_d_7_1_r     ged71r_i
                                            where
                                                    ged71r_i.master_id = gpm.master_id
                                                and ged71r_i.revision = gpm.revision
                                                and ged71r_i.entity_id = gpm.entity_id
                                                and mllt.llt_code = ged71r_i.d_7_1_r_1b
                                                and mllt.meddra_version = ged71r_i.d_7_1_r_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                ged71r_i.master_id,
                                                ged71r_i.revision
                                        )                                                                                  as incident_patient_medical_history_meddra_code
                                        ,
                                        (
                                            select
                                                listagg(ged81r.d_8_r_1, '; ' on overflow truncate '...' without count) within group(     --change as per v5.0
                                                order by
                                                    ged81r.id
                                                )
                                            from
                                                halo.gom_e2br3_d_8_r ged81r
                                            where
                                                    ged81r.master_id = gpm.master_id
                                                and ged81r.revision = gpm.revision
                                                and ged81r.entity_id = gpm.entity_id
                                            group by
                                                ged81r.master_id,
                                                ged81r.revision
                                        )                                                                                  as incident_patient_drug_history_reported_drug
                                        ,
                                        ge23gk.id                                                                          as incident_product_id
                                        ,
                                        ge23gk.sort_order                                                                  as incident_product_sort_order
                                        ,
                                        ge23gk.g_k_2_2                                                                     as incident_drug_reported_name
                                        ,

--    ge23gk.map_reported_term_id                                                        AS incident_drug_coded_name_mpid, --added as per v4.0
                                        (
                                            select
                                                pi.product_name_variation_display
                                            from
                                                     halo.map_reported_term m
                                                join halo.mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                                            where
                                                m.map_reported_term_id = ge23gk.map_reported_term_id
                                        )                                                                                  as incident_drug_coded_name_mpid
                                        ,
                                        ge23gk.drug_name_override                                                          as incident_drug_coded_name
                                        ,
                                        (
                                            select
                                                --gpm_prod.master_title
                                                listagg(distinct gpm_prod.master_title, '; ' on overflow truncate '...' without count  --change as per v5.0
                                                ) within group(
                                                order by
                                                    gpm_prod.master_id
                                                )
                                            from
                                                     halo.map_reported_term m
                                                join halo.mpd_pi                            pi on m.mpd_pi_id = pi.mpd_pi_id
                                                                       and ( pi.nullified_date is null ) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                                                join halo.mpd_pi_link_mp                    l on m.mpd_pi_id = l.mpd_pi_id
                                                join halo.mpd_mp                            mp on l.mpd_mp_id = mp.mpd_mp_id
                                                join halo.gom_process_master_linked_records gmpl_grp on mp.master_id = gmpl_grp.linked_master_id
                         -- join need to be checked
                                                join halo.gom_process_master                gpm_prod on gpm_prod.master_id = gmpl_grp.master_id
                                                                                         and gpm_prod.revision = gmpl_grp.revision
                                                                                         and gpm_prod.master_deactivated = 0
                                                                                         and gpm_prod.current_revision = 1
                                            where
                                                m.map_reported_term_id = ge23gk.map_reported_term_id
                                        )                                                                                  as product_group_name
                                        ,
                                        (
                                            select
                                                listagg(gecgk23r.g_k_2_3_r_1, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                (
                                                order by
                                                    gecgk23r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_2_3_r gecgk23r
                                            where
                                                    gecgk23r.master_id = gpm.master_id
                                                and gecgk23r.revision = gpm.revision
                                                and ge23gk.id = gecgk23r.product_id
                                            group by
                                                gecgk23r.master_id,
                                                gecgk23r.revision
                                        )                                                                                  as incident_drug_substance_name
--                                        ,
--                                        (
--                                            SELECT
--                                                LISTAGG(sgm.master_title, ': ' ON OVERFLOW TRUNCATE)
--                                            FROM
--                                                     halo.map_reported_term map
--                                                JOIN halo.mpd_pi_link_mp                l ON l.mpd_pi_id = map.mpd_pi_id
--                                                                              AND l.nullified_date IS NULL
--                                                JOIN halo.mpd_mp mp
--                                                JOIN halo.gom_process_master            mpm ON mpm.master_id = mp.master_id
--                                                                                    AND mpm.revision = mp.revision
--                                                                                    AND mpm.current_revision = 1
--                                                                                    AND mpm.master_deactivated = 0 ON mp.mpd_mp_id = l.mpd_mp_id
--                                                JOIN halo.mpd_mp_pp                     pp ON pp.mpd_mp_id = mp.mpd_mp_id
--                                                JOIN halo.mpd_mp_pp_ing                 ing ON ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
--                                                JOIN halo.mpd_substance                 s ON s.mpd_substance_id = ing.mpd_substance_id
--                                                JOIN halo.mpd_substance_group_substance sgs ON sgs.mpd_substance_id = s.mpd_substance_id
--                                                JOIN halo.mpd_substance_group           sg ON sg.mpd_substance_group_id = sgs.mpd_substance_group_id
--                                                JOIN halo.gom_process_master            sgm ON sgm.master_id = sg.master_id
--                                                                                    AND sgm.revision = sg.revision
--                                                                                    AND sgm.master_deactivated = 0
--                                            WHERE
--                                                map.map_reported_term_id = ge23gk.map_reported_term_id
--                                        )                                                                                  AS incident_drug_substance_group_name
                                        , -- doubt Added as per v4.0
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gecgk23r.g_k_2_3_r_3b is not null then
                                                            gecgk23r.g_k_2_3_r_3a
                                                            || ' '
                                                            || gecgk23r.g_k_2_3_r_3b
                                                        else
                                                            'UNK'
                                                    end, '; ' on overflow truncate '...' without count) within group(  --change as per v5.0
                                                order by
                                                    gecgk23r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_2_3_r gecgk23r
                                            where
                                                    gecgk23r.master_id = gpm.master_id
                                                and gecgk23r.revision = gpm.revision
                                                and ge23gk.id = gecgk23r.product_id
                                            group by
                                                gecgk23r.master_id,
                                                gecgk23r.revision
                                        )                                                                                  as incident_drug_substance_strength_value_d
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_numval1 = ge23gk.g_k_1
                                                and lk.lv_refid = 514
                                        )                                                                                  as incident_drug_role
                                        ,
                                        decode(
                                            upper(ge23gk.g_k_2_5),
                                            'FALSE',
                                            'NO',
                                            'TRUE',
                                            'YES'
                                        )                                                                                  as incident_drug_blinding_status
                                        ,
                                        ge23gk.g_k_3_1                                                                     as incident_drug_authorisation_id
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    ge23gk.g_k_3_2 = lk.lv_charval2
                                                and lk.lv_refid = 1
                                        )                                                                                  as incident_drug_authorisation_country
                                        ,
                                        ge23gk.g_k_3_3                                                                     as incident_drug_authorisation_holder
                                        ,
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_9_1, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                (
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_pharm_form_description
                                        ,
                                        (
                                            select
                                                listagg(distinct rtrim(ltrim(upper(gegk4r.g_k_4_r_9_1))),
                                                                 '; ' on overflow truncate '...' without count) within --change as per v5.0
                                                                  group(
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_pharm_form_description_distinct
                                        , --Added as per v4.0
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_9_2b, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                (
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_pharm_form_term_id
                                        ,
                                        (
                                            select
                                                listagg(distinct gegk4r.g_k_4_r_9_2b, '; ' on overflow truncate '...' without count) within
                                                group  --change as per v5.0
                                                (
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as inc_drug_phar_form_term_id_dist
                                        , --Added as per v4.0
                                        (
                                            select
                                                listagg(msar.admin_route_name, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                (
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r  gegk4r,
                                                halo.mpd_st_admin_route msar
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                                and gegk4r.g_k_4_r_10_1_codelist = msar.mpd_st_admin_route_id
                                        )                                                                                  as incident_drug_dosage_roa_code_id
                                        ,
                                        (
                                            select
                                                listagg(distinct msar.admin_route_name, '; ' on overflow truncate '...' without count  --change as per v5.0
                                                ) within group(
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r  gegk4r,
                                                halo.mpd_st_admin_route msar
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                                and gegk4r.g_k_4_r_10_1_codelist = msar.mpd_st_admin_route_id
                                        )                                                                                  as incident_drug_dosage_roa_code_id_distinct
                                        , --Added as per v4.0
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_10_1, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                (
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dosage_roa_text
                                        ,
                                        (
                                            select
                                                listagg(distinct gegk4r.g_k_4_r_10_1, '; ' on overflow truncate '...' without count) within  --change as per v5.0
                                                 group(
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dosage_roa_text_distinct
                                        , --Added as per v4.0
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gegk4r.g_k_4_r_1b is not null then
                                                            gegk4r.g_k_4_r_1a
                                                            || ' '
                                                            || gegk4r.g_k_4_r_1b
                                                        else
                                                            'UNK'
                                                    end, '; ' on overflow truncate '...' without count) within group(   --change as per v5.0
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dose_d
                                        ,
                                        (
                                            select
                                                listagg(distinct
                                                    case
                                                        when gegk4r.g_k_4_r_1b is not null then
                                                            gegk4r.g_k_4_r_1a
                                                            || ' '
                                                            || gegk4r.g_k_4_r_1b
                                                        else
                                                            'UNK'
                                                    end, '; ' on overflow truncate '...' without count) within group(   --change as per v5.0
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dose_distinct_d
                                        ,  --Added as per v4.0
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gegk4r.g_k_4_r_3 is not null then
                                                            gegk4r.g_k_4_r_2
                                                            || ' '
                                                            || gegk4r.g_k_4_r_3
                                                        else
                                                            'UNK'
                                                    end, '; ' on overflow truncate '...' without count) within group(    --change as per v5.0
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dose_interval_d
                                        ,
                                        (
                                            select
                                                listagg(distinct
                                                    case
                                                        when gegk4r.g_k_4_r_3 is not null then
                                                            gegk4r.g_k_4_r_2
                                                            || ' '
                                                            || gegk4r.g_k_4_r_3
                                                        else
                                                            'UNK'
                                                    end, '; ' on overflow truncate '...' without count) within group(    -- change as per v5.0
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dose_interval_distinct_d
                                        ,  --Added as per v4.0
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_7, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                (
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_batch_num
                                        ,
                                        (
                                            select
                                                listagg(distinct gegk4r.g_k_4_r_7, '; ' on overflow truncate '...' without count) within      --change as per v5.0
                                                 group(
                                                order by
                                                    gegk4r.id           --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_batch_num_distinct
                                        , --Added as per v4.0
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gegk4r.g_k_4_r_4 is null
                                                             or gegk4r.g_k_4_r_5 is null then
                                                            'UNK'
                                                        else
                                                            nvl(
                                                                case
                                                                    when upper(gegk4r.g_k_4_r_4) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                                                    'NASK', 'NINF', 'PINF') then
                                                                        gegk4r.g_k_4_r_4
                                                                    when regexp_like(gegk4r.g_k_4_r_4,
                                                                                     '^[[:digit:]]+$') then
                                                                            case
                                                                                when length(gegk4r.g_k_4_r_4) = 8  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMMDD'), 'DD-MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_4) = 14 then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMMDDHH24MISS'
                                                                                    ), 'DD-MON-YYYY hh24:MI:SS')
                                                                                when length(gegk4r.g_k_4_r_4) = 6  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMM'), 'MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_4) = 4  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYY'), 'YYYY'
                                                                                    )
                                                                            end
                                                                    else
                                                                        null
                                                                end,
                                                                'UNK')
                                                            || ' - '
                                                            || nvl(
                                                                case
                                                                    when upper(gegk4r.g_k_4_r_5) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                                                    'NASK', 'NINF', 'PINF') then
                                                                        gegk4r.g_k_4_r_5
                                                                    when regexp_like(gegk4r.g_k_4_r_5,
                                                                                     '^[[:digit:]]+$') then
                                                                            case
                                                                                when length(gegk4r.g_k_4_r_5) = 8  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMMDD'), 'DD-MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_5) = 14 then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMMDDHH24MISS'
                                                                                    ), 'DD-MON-YYYY hh24:MI:SS')
                                                                                when length(gegk4r.g_k_4_r_5) = 6  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMM'), 'MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_5) = 4  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYY'), 'YYYY'
                                                                                    )
                                                                            end
                                                                    else
                                                                        null
                                                                end,
                                                                'UNK')
                                                    end,
                                                    '; ' on overflow truncate '...' without count) within group(   --change as per v5.0
                                                order by
                                                    gegk4r.id    --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dosage_admin_start_end_date_d
                                        ,
                                        (
                                            select
                                                listagg(distinct
                                                    case
                                                        when gegk4r.g_k_4_r_4 is null
                                                             or gegk4r.g_k_4_r_5 is null then
                                                            'UNK'
                                                        else
                                                            nvl(
                                                                case
                                                                    when upper(gegk4r.g_k_4_r_4) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                                                    'NASK', 'NINF', 'PINF') then
                                                                        gegk4r.g_k_4_r_4
                                                                    when regexp_like(gegk4r.g_k_4_r_4,
                                                                                     '^[[:digit:]]+$') then
                                                                            case
                                                                                when length(gegk4r.g_k_4_r_4) = 8  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMMDD'), 'DD-MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_4) = 14 then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMMDDHH24MISS'
                                                                                    ), 'DD-MON-YYYY hh24:MI:SS')
                                                                                when length(gegk4r.g_k_4_r_4) = 6  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMM'), 'MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_4) = 4  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_4, 'YYYY'), 'YYYY'
                                                                                    )
                                                                            end
                                                                    else
                                                                        null
                                                                end,
                                                                'UNK')
                                                            || ' - '
                                                            || nvl(
                                                                case
                                                                    when upper(gegk4r.g_k_4_r_5) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                                                    'NASK', 'NINF', 'PINF') then
                                                                        gegk4r.g_k_4_r_5
                                                                    when regexp_like(gegk4r.g_k_4_r_5,
                                                                                     '^[[:digit:]]+$') then
                                                                            case
                                                                                when length(gegk4r.g_k_4_r_5) = 8  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMMDD'), 'DD-MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_5) = 14 then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMMDDHH24MISS'
                                                                                    ), 'DD-MON-YYYY hh24:MI:SS')
                                                                                when length(gegk4r.g_k_4_r_5) = 6  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMM'), 'MON-YYYY'
                                                                                    )
                                                                                when length(gegk4r.g_k_4_r_5) = 4  then
                                                                                    to_char(to_date(gegk4r.g_k_4_r_5, 'YYYY'), 'YYYY'
                                                                                    )
                                                                            end
                                                                    else
                                                                        null
                                                                end,
                                                                'UNK')
                                                    end,
                                                    '; ' on overflow truncate '...' without count) within group(    --change as per v5.0
                                                order by
                                                    gegk4r.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dosage_admin_start_end_date_distinct_d
                                        , --Added as per v4.0
                                        (
                                            select
                                                listagg(decode(frequency_b_4_k_5_3, null, 'UNK', frequency_b_4_k_5_3),
                                                        '; ' on overflow truncate '...' without count) within group(            --change as per v5.0
                                                order by
                                                    gegk4r.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_administration_frequency
                                        ,
                                        (
                                            select
                                                listagg(distinct decode(frequency_b_4_k_5_3, null, 'UNK', frequency_b_4_k_5_3),
                                                                 '; ' on overflow truncate '...' without count) within group(   --change as per v5.0
                                                order by
                                                    gegk4r.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_administration_frequency_distinct
                                        ,
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gegk4r.g_k_4_r_6b is not null then
                                                            gegk4r.g_k_4_r_6a
                                                            || ' '
                                                            ||(
                                                                select
                                                                    lk.lv_charval2
                                                                from
                                                                    halo.gom_lv lk
                                                                where
                                                                        lower(lk.lv_charval1) = lower(gegk4r.g_k_4_r_6b)
                                                                    and lk.lv_refid = 508
                                                            )
--                                                            lk.lv_charval2
                                                        else
                                                            'UNK'
                                                    end,
                                                    '; ' on overflow truncate '...' without count) within group(           --change as per v5.0
                                                order by
                                                    gegk4r.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
--                                                halo.gom_lv            lk
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                                and gegk4r.product_id = ge23gk.id
--                                                AND lk.lv_charval1 = gegk4r.g_k_4_r_6b
--                                                AND lk.lv_refid = 508
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                                                  as incident_drug_administration_duration_d
                                        ,
                                        (
                                            select
                                                listagg(distinct
                                                    case
                                                        when gegk4r.g_k_4_r_6b is not null then
                                                            gegk4r.g_k_4_r_6a
                                                            || ' '
                                                            || lk.lv_charval2
                                                        else
                                                            'UNK'
                                                    end, '; ' on overflow truncate '...' without count) within group(       --change as per v5.0
                                                order by
                                                    gegk4r.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r,
                                                halo.gom_lv            lk
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                                and lk.lv_charval1 = gegk4r.g_k_4_r_6b
                                                and lk.lv_refid = 508
                                        )                                                                                  as incident_drug_administration_duration_distinct_d
                                        ,  --Added as per v4.0
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_8, '; ' on overflow truncate '...' without count) within group
                                                (
                                                order by
                                                    gegk4r.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dose_description
                                        ,
                                        (
                                            select
                                                listagg(distinct gegk4r.g_k_4_r_8, '; ' on overflow truncate '...' without count) within
                                                group(
                                                order by
                                                    gegk4r.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_dose_description_distinct
                                        , --Added as per v4.0
                                        (
                                            case
                                                when ge23gk.g_k_5b is not null then
                                                    ge23gk.g_k_5a
                                                    || ' '
                                                    || ge23gk.g_k_5b
                                                else
                                                    'UNK'
                                            end                          --change as per v5.0
                                        )                                                                                  as incident_drug_dose_cumulative_d
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 515
                                                and lk.lv_numval1 = ge23gk.g_k_8
                                        )                                                                                  as incident_drug_action_taken
                                        ,
                                        (
                                            select
                                                listagg(lk.lv_charval2, '; ' on overflow truncate '...' without count) within group(    --change as per v5.0
                                                order by
                                                    gegk1r_i.id  --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_10_r gegk1r_i,
                                                halo.gom_lv             lk
                                            where
                                                    gegk1r_i.master_id = gpm.master_id
                                                and gegk1r_i.revision = gpm.revision
                                                and gegk1r_i.product_id = ge23gk.id
                                                and lk.lv_charval1 = gegk1r_i.g_k_10_r
                                                and lk.lv_refid = 606
                                        )                                                                                  as incident_drug_additional_info_code
                                        ,
                                        (
                                            select
                                                listagg(gegk7r_i.g_k_7_r_1, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                (
                                                order by
                                                    gegk7r_i.id   --change as per v5.0
                                                )
                                            from
                                                halo.gom_e2br3_g_k_7_r gegk7r_i
                                            where
                                                    gegk7r_i.master_id = gpm.master_id
                                                and gegk7r_i.revision = gpm.revision
                                                and gegk7r_i.product_id = ge23gk.id
                                        )                                                                                  as incident_drug_indication
                                        ,
                                        (
                                            select
                                                listagg(mllt.llt_name
--                    || ' ('
--                    || to_char(mllt.llt_code)
--                    || ')'
                                                , '; ' on overflow truncate '...' without count) within group(     --change as per v5.0
                                                order by
                                                    gegk7r_i.id   --change as per v5.0
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_g_k_7_r     gegk7r_i
                                            where
                                                    gegk7r_i.master_id = gpm.master_id
                                                and gegk7r_i.revision = gpm.revision
                                                and mllt.llt_code = gegk7r_i.g_k_7_r_2b
                                                and mllt.meddra_version = gegk7r_i.g_k_7_r_2a
                                                and gegk7r_i.product_id = ge23gk.id
                                                and mllt.language_code = 'EN'
                                            group by
                                                gegk7r_i.master_id,
                                                gegk7r_i.revision
                                        )                                                                                  as incident_drug_indication_meddra_code
                                        ,
--                                        (
--                                            SELECT
--                                                LISTAGG(distinct gpm_prod.master_title, '; ' ON OVERFLOW TRUNCATE '...' WITHOUT COUNT) WITHIN GROUP    --change as per v5.0
--                                                (
--                                                ORDER BY
--                                                    gegk.sort_order   --change as per v5.0
--                                                )
--                                            FROM
--                                                gom_e2br3_g_k gegk
--                                                JOIN halo.map_reported_term m
--                                                 ON gegk.master_id=gpm.master_id
--                                                 AND m.map_reported_term_id = gegk.map_reported_term_id
--                                                 AND gegk.g_k_1 = 2
--                                                JOIN halo.mpd_pi             pi ON m.mpd_pi_id = pi.mpd_pi_id
--                                                                       AND ( pi.nullified_date IS NULL ) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
--                                                JOIN halo.mpd_pi_link_mp     l ON m.mpd_pi_id = l.mpd_pi_id
--                                                JOIN halo.mpd_mp             mp ON l.mpd_mp_id = mp.mpd_mp_id
--                                                JOIN halo.gom_process_master gpm_prod ON mp.master_id = gpm_prod.master_id
--                                                                                         AND master_wf_id = 721
--                                                                                         AND gpm_prod.master_deactivated = 0
--                                                                                         AND gpm_prod.current_revision = 1
----                                            FETCH FIRST 1 ROW ONLY
--                                        )
--                                        (
--                                            SELECT
--                                                LISTAGG(pi.product_name_variation_display, '; ' ON OVERFLOW TRUNCATE '...' WITHOUT COUNT
--                                                )  --updated in v0.4
--                                            FROM
--                                                halo.gom_e2br3_g_k gegk_i, halo.map_reported_term m
--                                                JOIN halo.mpd_pi        pi ON m.mpd_pi_id = pi.mpd_pi_id
--                                            WHERE
--                                                    m.map_reported_term_id = gegk_i.map_reported_term_id
--                                                AND gegk_i.g_k_1 = 2
----                                                AND gegk_i.sort_order != 1
--                                                AND gegk_i.master_id = gpm.master_id
--                                                AND gegk_i.revision = gpm.revision
--                                                AND gegk_i.entity_id = gpm.entity_id
--                                            GROUP BY
--                                                gegk_i.master_id
--                                        )
                                        (
                                            select
                                                listagg(nvl(wcf.drug_name, mpi.product_name_variation_display),
                                                        '; ' on overflow truncate '...' without count)
                                            from
                                                gom_e2br3_g_k gk
                                                left join whodd_c_full  wcf on drug_code = gk.whodrug_id
                                                                              and language_code = 'EN'
                                                left join (
                                                    select
                                                        pi.product_name_variation_display,
                                                        mrt.map_reported_term_id
                                                    from
                                                             mpd_pi pi
                                                        join map_reported_term mrt on pi.mpd_pi_id = mrt.mpd_pi_id
                                                )             mpi on mpi.map_reported_term_id = gk.map_reported_term_id
                                            where
                                                    gk.master_id = gpm.master_id
                                                and gk.revision = gpm.revision
                                                and gk.entity_id = gpm.entity_id
                                                and gk.g_k_1 = 2
                                            group by
                                                gk.master_id
                                        )                                                                                  as product_name_coded_conmed
                                        , --Field name changed as per v4.0
--                                        (
--                                            SELECT
--                                                LISTAGG(distinct gpm_prod.master_title, '; ' ON OVERFLOW TRUNCATE '...' WITHOUT COUNT) WITHIN GROUP      --change as per v5.0
--                                                (
--                                                ORDER BY
--                                                    gegk.sort_order   --change as per v5.0
--                                                )
--                                            FROM
--                                                gom_e2br3_g_k gegk
--                                                JOIN halo.map_reported_term m
--                                                 ON gegk.master_id=gpm.master_id
--                                                 AND m.map_reported_term_id = gegk.map_reported_term_id
--                                                 AND gegk.g_k_1 = 3
--                                                JOIN halo.mpd_pi             pi ON m.mpd_pi_id = pi.mpd_pi_id
--                                                                       AND ( pi.nullified_date IS NULL ) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
--                                                JOIN halo.mpd_pi_link_mp     l ON m.mpd_pi_id = l.mpd_pi_id
--                                                JOIN halo.mpd_mp             mp ON l.mpd_mp_id = mp.mpd_mp_id
--                                                JOIN halo.gom_process_master gpm_prod ON mp.master_id = gpm_prod.master_id
--                                                                                         AND master_wf_id = 721
--                                                                                         AND gpm_prod.master_deactivated = 0
--                                                                                         AND gpm_prod.current_revision = 1
----                                            FETCH FIRST 1 ROW ONLY
--                                        )
--(
--                                            SELECT
--                                                LISTAGG(pi.product_name_variation_display, '; ' ON OVERFLOW TRUNCATE '...' WITHOUT COUNT
--                                                )  --updated in v0.4
--                                            FROM
--                                                halo.gom_e2br3_g_k gegk_i, halo.map_reported_term m
--                                                JOIN halo.mpd_pi        pi ON m.mpd_pi_id = pi.mpd_pi_id
--                                            WHERE
--                                                    m.map_reported_term_id = gegk_i.map_reported_term_id
--                                                AND gegk_i.g_k_1 = 3
----                                                AND gegk_i.sort_order != 1
--                                                AND gegk_i.master_id = gpm.master_id
--                                                AND gegk_i.revision = gpm.revision
--                                                AND gegk_i.entity_id = gpm.entity_id
--                                            GROUP BY
--                                                gegk_i.master_id
--                                        )
                                        (
                                            select
                                                listagg(nvl(wcf.drug_name, mpi.product_name_variation_display),
                                                        '; ' on overflow truncate '...' without count)
                                            from
                                                gom_e2br3_g_k gk
                                                left join whodd_c_full  wcf on drug_code = gk.whodrug_id
                                                                              and language_code = 'EN'
                                                left join (
                                                    select
                                                        pi.product_name_variation_display,
                                                        mrt.map_reported_term_id
                                                    from
                                                             mpd_pi pi
                                                        join map_reported_term mrt on pi.mpd_pi_id = mrt.mpd_pi_id
                                                )             mpi on mpi.map_reported_term_id = gk.map_reported_term_id
                                            where
                                                    gk.master_id = gpm.master_id
                                                and gk.revision = gpm.revision
                                                and gk.entity_id = gpm.entity_id
                                                and g_k_1 = 3
                                            group by
                                                gk.master_id
                                        )                                                                                  as product_name_coded_interacting
                                        ,
                                        gec_iv.sort_order                                                                  as incident_event_sort_order
                                        ,
                                        gec_iv.id                                                                          as incident_event_id
                                        ,
                                        gec_iv.e_i_1_2                                                                     as incident_event_as_reported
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
                                        )                                                                                  as incident_event_meddra_soc_d
                                        ,
                                        (
                                            select
                                                mf.hlgt_name
                                            from
                                                halo.meddra_full mf
                                            where
                                                    mf.language_code = 'EN'
                                                and mf.hlgt_code = gec_iv.e_i_2_1b_hlgt_code
                                                and gec_iv.entity_id = gpm.entity_id
                                                and rownum <= 1
                                        )                                                                                  as incident_event_meddra_hlgt_d
                                        ,
                                        (
                                            select
                                                mf.hlt_name
                                            from
                                                halo.meddra_full mf
                                            where
                                                    mf.language_code = 'EN'
                                                and mf.hlt_code = gec_iv.e_i_2_1b_hlt_code
                                                and gec_iv.entity_id = gpm.entity_id
                                                and rownum <= 1
                                        )                                                                                  as incident_event_meddra_hlt_d
                                        ,
                                        (
                                            select
                                                mpt.pt_name
                                            from
                                                halo.meddra_pref_term mpt
                                            where
                                                    mpt.pt_code = gec_iv.e_i_2_1b_pt_code
                                                and mpt.meddra_version = gec_iv.e_i_2_1a
                                                and mpt.language_code = 'EN'
                                        )                                                                                  as incident_event_meddra_pt_d
                                        ,
--
                                        (
                                            select
                                                mllt.llt_name
                                            from
                                                halo.meddra_low_level_term mllt
                                            where
                                                    mllt.llt_code = gec_iv.e_i_2_1b
                                                and mllt.meddra_version = gec_iv.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                        )                                                                                  as incident_event_meddra_llt_d
                                        ,
--
                                        (
                                            select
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
                                            from
                                                halo.meddra_low_level_term mllt
                                            where
                                                    mllt.llt_code = gec_iv.e_i_2_1b
                                                and mllt.meddra_version = gec_iv.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                        )                                                                                  as incident_event_seriousness_d
                                        ,
                                        decode(
                                            upper(gec_iv.e_i_3_2a),
                                            'TRUE',
                                            'Y',
                                            'N'
                                        )                                                                                  as incident_event_seriousness_fatal
                                        ,
                                        decode(
                                            upper(gec_iv.e_i_3_2b),
                                            'TRUE',
                                            'Y',
                                            'N'
                                        )                                                                                  as incident_event_seriousness_life_threatening
                                        ,
                                        decode(
                                            upper(gec_iv.e_i_3_2c),
                                            'TRUE',
                                            'Y',
                                            'N'
                                        )                                                                                  as incident_event_seriousness_hospitalisation
                                        ,
                                        decode(
                                            upper(gec_iv.e_i_3_2d),
                                            'TRUE',
                                            'Y',
                                            'N'
                                        )                                                                                  as incident_event_seriousness_disabling
                                        ,
                                        decode(
                                            upper(gec_iv.e_i_3_2e),
                                            'TRUE',
                                            'Y',
                                            'N'
                                        )                                                                                  as incident_event_seriousness_congential_anomaly
                                        ,
                                        decode(
                                            upper(gec_iv.e_i_3_2f),
                                            'TRUE',
                                            'Y',
                                            'N'
                                        )                                                                                  as incident_event_seriousness_medically_important
                                        ,
                                        (
                                            select
                                                gl.lv_charval1
                                            from
                                                halo.gom_lv gl
                                            where
                                                    gl.lv_numval1 = gec_iv.e_i_7
                                                and gl.lv_refid = 519
                                        )                                                                                  as incident_event_outcome
                                        ,
                                        case
                                            when upper(gec_iv.e_i_4) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                          'NASK', 'NINF', 'PINF' ) then
                                                gec_iv.e_i_4
                                            when regexp_like ( gec_iv.e_i_4,
                                                               '^[[:digit:]]+$' ) then
                                                    case
                                                        when length(gec_iv.e_i_4) = 8  then
                                                            to_char(to_date(gec_iv.e_i_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                        when length(gec_iv.e_i_4) = 14 then
                                                            to_char(to_date(gec_iv.e_i_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                            )
                                                        when length(gec_iv.e_i_4) = 6  then
                                                            to_char(to_date(gec_iv.e_i_4, 'YYYYMM'), 'MON-YYYY')
                                                        when length(gec_iv.e_i_4) = 4  then
                                                            to_char(to_date(gec_iv.e_i_4, 'YYYY'), 'YYYY')
                                                    end
                                            else
                                                null
                                        end                                                                                as incident_event_start_date
                                        ,
                                        case
                                            when upper(gec_iv.e_i_5) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                          'NASK', 'NINF', 'PINF' ) then
                                                gec_iv.e_i_5
                                            when regexp_like ( gec_iv.e_i_5,
                                                               '^[[:digit:]]+$' ) then
                                                    case
                                                        when length(gec_iv.e_i_5) = 8  then
                                                            to_char(to_date(gec_iv.e_i_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                        when length(gec_iv.e_i_5) = 14 then
                                                            to_char(to_date(gec_iv.e_i_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                            )
                                                        when length(gec_iv.e_i_5) = 6  then
                                                            to_char(to_date(gec_iv.e_i_5, 'YYYYMM'), 'MON-YYYY')
                                                        when length(gec_iv.e_i_5) = 4  then
                                                            to_char(to_date(gec_iv.e_i_5, 'YYYY'), 'YYYY')
                                                    end
                                            else
                                                null
                                        end                                                                                as incident_event_stop_date
                                        ,
                                        gec_iv.e_i_intensity                                                               as incident_event_intensity
                                        ,
                                        (
                                            select
                                                listagg(geki.g_k_9_i_2_r_1
                                                        || ': '
                                                        || geki.g_k_9_i_2_r_3, '; ' on overflow truncate '...' without count) within group    --change as per v5.0
                                                        (
                                                order by
                                                    geki.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_9_i geki
                                            where
                                                upper(geki.g_k_9_i_2_r_1) in ( 'SPONSOR', 'MAH' )
                                                and geki.master_id = gpm.master_id
                                                and geki.revision = gpm.revision
                                                and geki.entity_id = gpm.entity_id
                                                and geki.product_id = ge23gk.id
                                                and geki.event_id = gec_iv.id
                                        )                                                                                  as incident_drug_event_assessment_result_determined_d
                                        , --changed as per v4.0
                                        (
                                            select
                                                listagg(geki.g_k_9_i_2_r_1
                                                        || ': '
                                                        || geki.g_k_9_i_2_r_3, '; ' on overflow truncate '...' without count) within group     --change as per v5.0
                                                        (
                                                order by
                                                    geki.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_9_i geki
                                            where
                                                upper(geki.g_k_9_i_2_r_1) not in ( 'SPONSOR', 'MAH' )
                                                and geki.master_id = gpm.master_id
                                                and geki.revision = gpm.revision
                                                and geki.entity_id = gpm.entity_id
                                                and geki.product_id = ge23gk.id
                                                and geki.event_id = gec_iv.id
                                        )                                                                                  as incident_drug_event_assessment_result_reported_d
                                        , --changed as per v4.0
                                        (
                                            select
                                                case
                                                    when g_k_9_i_2_r_3 is null then
                                                        null
                                                    when g_k_9_i_2_r_3 in (
                                                        select
                                                            lv_charval2
                                                        from
                                                            halo.gom_lv
                                                        where
                                                                lv_refid = 524
                                                            and lv_charval1 = 1
                                                    ) then
                                                        'Reasonable possibility'
                                                    else
                                                        'No reasonable possibility'
                                                end as t1
                                            from
                                                halo.gom_e2br3_g_k_9_i ge2bgk
                                            where
                                                    ge2bgk.master_id = gpm.master_id
                                                and ge2bgk.revision = gpm.revision
                                                and ge2bgk.entity_id = gpm.entity_id
                                                and ge2bgk.product_id = ge23gk.id
                                                and ge2bgk.event_id = gec_iv.id
                                                and rownum <= 1
                                        )                                                                                  as incident_drug_event_assessment_result_worsecase_d
                                        ,
                                        (
                                            select
                                                case
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '3' then
                                                        'Unknown'
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '2' then
                                                        'Unlisted'
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '1' then
                                                        'Listed'
                                                    else
                                                        null
                                                end
                                            from
                                                halo.gom_e2br3_g_k_9_i gegk9i_i
                                            where
                                                    gegk9i_i.master_id = gpm.master_id
                                                and gegk9i_i.revision = gpm.revision
                                                and gegk9i_i.entity_id = gpm.entity_id
                                                and gegk9i_i.product_id = ge23gk.id
                                                and gegk9i_i.event_id = gec_iv.id
                                                and rownum <= 1
                                        )                                                                                  as incident_drug_event_listedness_primary
                                        ,
                                        (
                                            select
                                                listagg(gl.datasheet_name
                                                        || ': '
                                                        || gec_iv.e_i_2_1b
                                                        || ' = '
                                                        || gl.assessment, '; ' on overflow truncate '...' without count) within group       --change as per v5.0
                                                        (
                                                order by
                                                    gl.master_id     -- doubt
                                                )
                                            from
                                                halo.gom_event_listedness gl
                                            where
                                                    gl.master_id = gpm.master_id
                                                and gl.revision = gpm.revision
                                                and gl.product_id = ge23gk.id
                                                and gl.event_id = gec_iv.id
                                                and gl.entity_id = gpm.entity_id
                                        )                                                                                  as incident_drug_event_assessment_datasheet_d
                                        , --to be added as per v4.0

                           -- NULL                                                 AS susar_d,
                                        (
                                            select
                                                case
                                                    when ( gegk9i_i.g_k_9_i_3_1a is null
                                                           or gegk9i_i.g_k_9_i_3_1b is null ) then
                                                        'UNK'
                                                    else
                                                        gegk9i_i.g_k_9_i_3_1a
                                                        || ' '
                                                        || gegk9i_i.g_k_9_i_3_1b
                                                end --change as per v5.0
                                            from
                                                halo.gom_e2br3_g_k_9_i gegk9i_i
                                            where
                                                    gegk9i_i.master_id = gpm.master_id
                                                and gegk9i_i.revision = gpm.revision
                                                and gegk9i_i.entity_id = gpm.entity_id
                                                and gegk9i_i.product_id = ge23gk.id
                                                and gegk9i_i.event_id = gec_iv.id
                                                and rownum <= 1
                                        )                                                                                  as incident_drug_event_start_time_interval_d
                                        ,
                                        (
                                            select
                                                case
                                                    when ( gegk9i_i.g_k_9_i_3_2a is null
                                                           or gegk9i_i.g_k_9_i_3_2b is null ) then
                                                        'UNK'
                                                    else
                                                        gegk9i_i.g_k_9_i_3_2a
                                                        || ' '
                                                        || gegk9i_i.g_k_9_i_3_2b
                                                end  --change as per v5.0
                                            from
                                                halo.gom_e2br3_g_k_9_i gegk9i_i
                                            where
                                                    gegk9i_i.master_id = gpm.master_id
                                                and gegk9i_i.revision = gpm.revision
                                                and gegk9i_i.entity_id = gpm.entity_id
                                                and gegk9i_i.product_id = ge23gk.id
                                                and gegk9i_i.event_id = gec_iv.id
                                                and rownum <= 1
                                        )                                                                                  as incident_drug_event_end_time_interval_d
                                        ,
                                        (
                                            select
            --ge2bgk.g_k_9_i_4
                                                glv.lv_charval1
                                            from
                                                halo.gom_e2br3_g_k_9_i ge2bgk,
                                                halo.gom_lv            glv
                                            where
                                                    glv.lv_refid = 517
                                                and glv.lv_numval1 = ge2bgk.g_k_9_i_4
                                                and ge2bgk.master_id = gpm.master_id
                                                and ge2bgk.revision = gpm.revision
                                                and ge2bgk.entity_id = gpm.entity_id
                                                and ge2bgk.product_id = ge23gk.id
                                                and ge2bgk.event_id = gec_iv.id
                                                and rownum <= 1
                                        )                                                                                  as incident_drug_event_recur
                                        ,
                                        case
                                            when gec_iv.e_i_6b is not null then
                                                gec_iv.e_i_6a
                                                || ' '
                                                || gec_iv.e_i_6b
                                            else
                                                'Unk'
                                        end                                                                                as incident_event_duration
                                        , --Added as per v4.0
                                        (
                                            select
                                                listagg(distinct decode(ae_dechallenge, 1, 'Positive', 2, 'Negative',
                                                                        3, 'Not Applicable', 4, 'Unknown', 'null'),
                                                                 '; ' on overflow truncate '...' without count) within  --change as per v5.0
                                                                  group(
                                                order by
                                                    ge2bgk.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_9_i ge2bgk
--            halo.gom_lv            glv
                                            where
--                glv.lv_refid = 517
--            AND glv.lv_numval1 = ge2bgk.ae_dechallenge
                                                    ge2bgk.master_id = gpm.master_id
                                                and ge2bgk.revision = gpm.revision
                                                and ge2bgk.entity_id = gpm.entity_id
                                                and ge2bgk.product_id = ge23gk.id
                                                and ge2bgk.event_id = gec_iv.id
            --AND rownum <= 1
                                        )                                                                                  as incident_drug_event_dechallenge
                                        ,
                                        (
                                            select
                                                listagg(distinct decode(ae_rechallenge, 1, 'Positive', 2, 'Negative',
                                                                        3, 'Not Applicable', 4, 'Unknown', null),
                                                                 '; ' on overflow truncate '...' without count) within    --change as per v5.0
                                                                  group(
                                                order by
                                                    ge2bgk.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_9_i ge2bgk
--            halo.gom_lv            glv
                                            where
--                glv.lv_refid = 517
--            AND glv.lv_numval1 = ge2bgk.g_k_9_i_4
                                                    ge2bgk.master_id = gpm.master_id
                                                and ge2bgk.revision = gpm.revision
                                                and ge2bgk.entity_id = gpm.entity_id
                                                and ge2bgk.product_id = ge23gk.id
                                                and ge2bgk.event_id = gec_iv.id
                                        )                                                                                  as incident_drug_event_rechallenge
                                        , --changed as per v4.0
                                        geh.h_1                                                                            as incident_narrative
                                        , --clob field
                                        geh.h_4                                                                            as incident_sender_comments
                                        , -- clob field
                                        (
                                            select
                                                listagg(keyword, '; ' on overflow truncate '...' without count) within group(       --change as per v5.0
                                                order by
                                                    master_id
                                                )
                                            from
                                                halo.gom_process_master_x_keywords gpmx
                                            where
                                                    upper(gpmx.context) = 'TAG'
                                                and gpmx.master_id = gpm.master_id
                                                and gpmx.entity_id = gpm.entity_id
                                        )                                                                                  as keyword
                                        ,
                                        (
                                            select
                                                listagg(keyword, '; ' on overflow truncate '...' without count) within group(  --change as per v5.0
                                                order by
                                                    master_id
                                                )
                                            from
                                                halo.gom_process_master_x_keywords gpmx
                                            where
                                                    upper(gpmx.context) = 'CLASSIFICATION'
                                                and gpmx.master_id = gpm.master_id
                                                and gpmx.entity_id = gpm.entity_id
                                        )                                                                                  as keyword_classification
                                        ,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    glv.lv_numval1 = gpm.master_type
                                                and glv.lv_refid = 10
                                        )                                                                                  as report_type
                                        ,
                                        (
                                            select
                                                listagg(gec191.c_1_9_1_r_1
                                                        || ': '
                                                        || gec191.c_1_9_1_r_2, '; ' on overflow truncate '...' without count) within group  --change as per v5.0
                                                        (
                                                order by
                                                    id
                                                ) end
                                            from
                                                halo.gom_e2br3_c_1_9_1_r gec191
                                            where
                                                    gpm.master_id = gec191.master_id
                                                and gpm.revision = gec191.revision
                                                and gec191.entity_id = gpm.entity_id
                                                and gec191.c_1_9_1_r_2 is not null
                                            group by
                                                gec191.master_id,
                                                gec191.revision
                                        )                                                                                  as incident_case_identifier_d
                                        ,
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gea.event_pt is null then
                                                            null
                                                        else
                                                            (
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
                                                            || gea.event_adjudication_result
                                                    end, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gea.event_pt
                                                )
                                            from
                                                halo.gom_event_adjudication gea
                                            where
                                                    gpm.master_id = gea.master_id
                                                and gpm.revision = gea.revision
                                                and gpm.entity_id = gea.entity_id
                                                and gea.event_pt = gec_iv.e_i_2_1b_pt_code
                                        )                                                                                  as incident_event_adjudication_result_d
                                        ,
                                        ge23gk.whodrug_id                                                                  as incident_drug_whodd_code
                                        ,
                                        (
                                            case length(ge23gk.whodrug_id)
                                                when 35 then
                                                    (
                                                        select
                                                            drug_name
                                                            || '@'
                                                            || product_type_code
                                                        from
                                                            wdd w
                                                        where
                                                                w.language_code = 'EN'
                                                            and ge23gk.whodrug_version = w.short_version
                                                            and ge23gk.whodrug_id = w.drug_code_l5
                                                    )
                                                when 24 then
                                                    (
                                                        select
                                                            drug_name
                                                            || '@'
                                                            || product_type_code
                                                        from
                                                            wdd w
                                                        where
                                                                w.language_code = 'EN'
                                                            and ge23gk.whodrug_version = w.short_version
                                                            and ge23gk.whodrug_id = w.drug_code_l4
--              and w.drug_code_l5 is null
                                                    )
                                                when 13 then
                                                    (
                                                        select
                                                            drug_name
                                                            || '@'
                                                            || product_type_code
                                                        from
                                                            wdd w
                                                        where
                                                                w.language_code = 'EN'
                                                            and ge23gk.whodrug_version = w.short_version
                                                            and ge23gk.whodrug_id = w.drug_code_l3
--              and w.drug_code_l4 is null
                                                    )
                                                when 9  then
                                                    (
                                                        select
                                                            drug_name
                                                            || '@'
                                                            || product_type_code
                                                        from
                                                            wdd w
                                                        where
                                                                w.language_code = 'EN'
                                                            and ge23gk.whodrug_version = w.short_version
                                                            and ge23gk.whodrug_id = w.drug_code_l2
--              and w.drug_code_l3 is null
                                                    )
                                                when 6  then
                                                    (
                                                        select
                                                            drug_name
                                                            || '@'
                                                            || product_type_code
                                                        from
                                                            wdd w
                                                        where
                                                                w.language_code = 'EN'
                                                            and ge23gk.whodrug_version = w.short_version
                                                            and ge23gk.whodrug_id = w.drug_code_l4
--              and w.drug_record_num is null
                                                    )
                                            end
                                        )                                                                                  as prod_name_type
                                        ,                                           
--  (case length(ge23gk.whodrug_id)
--        when 35 
--        then (select listagg(atc_names,';' on overflow truncate)
--              from wdd w 
--              where w.language_code = 'EN'
--              and ge23gk.whodrug_version = w.short_version
--              and ge23gk.whodrug_id = w.drug_code_l5)
--        when 24 
--        then (select listagg(atc_names,';' on overflow truncate)
--              from wdd w 
--              where w.language_code = 'EN'
--              and ge23gk.whodrug_version = w.short_version
--              and ge23gk.whodrug_id = w.drug_code_l4
----              and w.drug_code_l5 is null
--              )
--        when 13 
--        then (select listagg(atc_names,';' on overflow truncate) 
--              from wdd w 
--              where w.language_code = 'EN'
--              and ge23gk.whodrug_version = w.short_version
--              and ge23gk.whodrug_id = w.drug_code_l3
----              and w.drug_code_l4 is null
--              )
--        when 9 
--        then (select listagg(atc_names,';' on overflow truncate)
--              from wdd w 
--              where w.language_code = 'EN'
--              and ge23gk.whodrug_version = w.short_version
--              and ge23gk.whodrug_id = w.drug_code_l2
----              and w.drug_code_l3 is null
--              )
--        when 6 
--        then (select listagg(atc_names,';' on overflow truncate)
--              from wdd w 
--              where w.language_code = 'EN'
--              and ge23gk.whodrug_version = w.short_version
--              and ge23gk.whodrug_id = w.drug_code_l4
----              and w.drug_record_num is null
--              )      
--              end) as atc_data    
                                        (
                                            select
                                                listagg(distinct a.atc_code, ';' on overflow truncate)
                                            from
                                                     halo.whodd_c_med_prod mp
                                                join halo.whodd_c_thg_grp g on mp.med_prod_id = g.med_prod_id
                                                                               and mp.whodd_c_version_id = g.whodd_c_version_id
                                                join halo.whodd_c_atc     a on g.atc_code = a.atc_code
                                                                           and g.whodd_c_version_id = a.whodd_c_version_id
                                            where
                                                    mp.whodd_c_version_id = (
                                                        select
                                                            whodd_c_version_id
                                                        from
                                                            halo.whodd_c_version
                                                        where
                                                                short_version = ge23gk.whodrug_version
                                                            and language_code = 'EN'
                                                    )
                                                and mp.drug_code_l5 like ( ge23gk.whodrug_id || '%' )
                                                and a.language_code = 'EN'
                                        )                                                                                  as atc_code
                                        , 
--null
                                        (
                                            select
                                                listagg(distinct a.atc_text, ';' on overflow truncate)
                                            from
                                                     halo.whodd_c_med_prod mp
                                                join halo.whodd_c_thg_grp g on mp.med_prod_id = g.med_prod_id
                                                                               and mp.whodd_c_version_id = g.whodd_c_version_id
                                                join halo.whodd_c_atc     a on g.atc_code = a.atc_code
                                                                           and g.whodd_c_version_id = a.whodd_c_version_id
                                            where
                                                    mp.whodd_c_version_id = (
                                                        select
                                                            whodd_c_version_id
                                                        from
                                                            halo.whodd_c_version
                                                        where
                                                                short_version = ge23gk.whodrug_version
                                                            and language_code = 'EN'
                                                    )
                                                and mp.drug_code_l5 like ( ge23gk.whodrug_id || '%' )
                                                and a.language_code = 'EN'
                                        )                                                                                  as atc_name
                                    from
                                             halo.gom_process_master gpm
                                        join halo.gom_e2br3_g_k        ge23gk on gpm.master_id = ge23gk.master_id
                                                                          and gpm.revision = ge23gk.revision
                                                                          and ge23gk.entity_id = gpm.entity_id
                                        join halo.gom_e2br3_e          gec_iv on gec_iv.master_id = gpm.master_id
                                                                        and gec_iv.revision = gpm.revision
                                                                        and gec_iv.entity_id = gpm.entity_id
                                        left join halo.gom_wf_task_instance gwti on gpm.master_id = gwti.wf_task_processrecordid
                                                                                    and gpm.master_wf_id = gwti.wf_id
                                                                                    and gwti.entity_id = gpm.entity_id
                                                                                    and gpm.revision = gwti.process_record_revision
                                                                                    and gwti.wf_task_instance_id in (
                                            select
                                                max(gwti2.wf_task_instance_id) wf_task_instance_id
                                            from
                                                halo.gom_wf_task_instance gwti2
                                            group by
                                                gwti2.wf_task_processrecordid, gwti2.process_record_revision
                                        )
                                        left join (
                                            select
                                                id,
                                                master_id,
                                                revision,
                                                seq_num,
                                                h_1,
                                                h_1_comprehend,
                                                h_2,
                                                h_4,
                                                case
                                                    when (
                                                        select
                                                            count(1)
                                                        from
                                                            halo.gom_e2br3_e
                                                        where
                                                            ( e_i_3_2a = 'true'
                                                              or e_i_3_2b = 'true'
                                                              or e_i_3_2c = 'true'
                                                              or e_i_3_2d = 'true'
                                                              or e_i_3_2f = 'true' )
                                                            and gom_e2br3_e.master_id = gom_e2br3_h.master_id
                                                            and gom_e2br3_e.revision = gom_e2br3_h.revision
                                                    ) > 0 then
                                                        'Serious'
                                                    else
                                                        'Non-serious'
                                                end as case_ser_calculated,
                                                additional_notes,
                                                entity_id
                                            from
                                                halo.gom_e2br3_h
                                        )                         geh on gpm.master_id = geh.master_id
                                                 and gpm.revision = geh.revision
                                                 and gpm.entity_id = geh.entity_id
                                        left join halo.gom_e2br3_c          gec on gec.master_id = gpm.master_id
                                                                          and gpm.revision = gec.revision
                                                                          and gec.entity_id = gpm.entity_id
                                        left join halo.gom_e2br3_d          ge2b3d on gpm.master_id = ge2b3d.master_id
                                                                             and gpm.revision = ge2b3d.revision
                                                                             and ge2b3d.entity_id = gpm.entity_id
                                        left join halo.gom_e2br3_c_2_r      ge2c2r on gpm.master_id = ge2c2r.master_id
                                                                                 and gpm.revision = ge2c2r.revision
                                                                                 and ge2c2r.entity_id = gpm.entity_id
                                                                                 and ge2c2r.c_2_r_5 = 1
                                    where
                                            gpm.master_coreprocess = 1
                                        and gpm.master_id = v_master_list(indx).master_id
                                        and gpm.revision = v_master_list(indx).revision
                                        and gpm.entity_id = enty_data.entity_id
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
                            tgt.incident_drug_administration_frequency_distinct = src.incident_drug_administration_frequency_distinct
                            ,
                            tgt.incident_drug_administration_duration_d = src.incident_drug_administration_duration_d,
                            tgt.incident_drug_administration_duration_distinct_d = src.incident_drug_administration_duration_distinct_d
                            ,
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
                            tgt.incident_drug_event_assessment_result_reported_d = src.incident_drug_event_assessment_result_reported_d
                            ,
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
                                       enty_data.entity_id,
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
                        a.entity_id = enty_data.entity_id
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
                    proc_mart_error_log('ERROR WHILE Deleting events records from dimension. '
                                        || ' '
                                        || sqlerrm
                                        || ' '
                                        || sqlcode
                                        || ' '
                                        || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);

            end;
--------------
--            BEGIN
--                UPDATE halo.dimension_configuration
--                SET
--                    value = v_current_run
--                WHERE
--                        parameter = 'EVENT_PROD_LAST_RUN'
--                    AND entity_id = enty_data.entity_id;
--
--                COMMIT;
--            EXCEPTION
--                WHEN OTHERS THEN
--                    ROLLBACK;
--                    proc_mart_error_log('ERROR WHILE UPDATING CURRENT DATE IN TABLE dimension_configuration '
--                                                                       || ' '
--                                                                       || sqlerrm
--                                                                       || ' '
--                                                                       || sqlcode
--                                                                       || ' '
--                                                                       || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id
--                                                                       );
--
--            END;
    /***********************END OF MERGE************/
            proc_mart_activity_log('Completed run for entity id '
                                   || enty_data.entity_id
                                   || '. ACTIVITY STATUS : END INCREMENTAL SUCCESSFULLY. TOTAL '
                                   || d_rows_affected
                                   || ' ROWS UPDATED. ', enty_data.entity_id);

        end loop;

    exception
        when others then
            proc_mart_error_log('ERROR IN PROCEDURE'
                                || ' '
                                || sqlerrm
                                || ' '
                                || sqlcode
                                || ' '
                                || dbms_utility.format_error_backtrace, v_db_object, null);
    end;

    procedure proc_mart_activity_log (
        acty_desc varchar2,
        entity_id number
    ) is
    /******************************************************************************
   NAME:       PROC_MART_ACTIVITY_LOG
   PURPOSE:    Created for logging start/stop time for data load
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        v_db_object varchar2(4000) := 'PKG_MART_EVNT_PROD_LINE_IMPORT.PROC_MART_ACTIVITY_LOG';
    begin
        insert into halo.dimension_execution_log (
            activity_id,
            activity_description,
            activity_time,
            activity_entity_id
        ) values ( seq_mart_actvy_log.nextval,
                   acty_desc,
                   current_timestamp,
                   entity_id );

        commit;
    exception
        when others then
            rollback;
            proc_mart_error_log('ERROR WHILE LOGGING DATA IN ACTVY_LOG '
                                || sqlerrm
                                || sqlcode
                                || ' '
                                || dbms_utility.format_error_backtrace, v_db_object, null);

    end;

    procedure proc_mart_error_log (
        er_desc   varchar2,
        er_obj    varchar2,
        entity_id number
    ) is
      /******************************************************************************
   NAME:       PROC_MART_ERROR_LOG
   PURPOSE:    Created for logging error during data load
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        pragma autonomous_transaction;
    begin
        insert into halo.dimension_stage_error_log (
            error_id,
            error_description,
            error_time,
            error_object,
            error_entity_id
        ) values ( seq_mart_err_log.nextval,
                   er_desc,
                   current_timestamp,
                   er_obj,
                   entity_id );

        commit;
    exception
        when others then
            raise;
    end;

end pkg_mart_evnt_prod_line_import_old_v1;
/

