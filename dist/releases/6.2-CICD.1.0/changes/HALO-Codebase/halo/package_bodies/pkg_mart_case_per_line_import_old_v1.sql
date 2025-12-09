-- liquibase formatted sql
-- changeset HALO:1764246393927 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_case_per_line_import_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_case_per_line_import_old_v1.sql:null:874a5ce65a52af45001c4cab1b93a97d53845b16:create

create or replace package body halo.pkg_mart_case_per_line_import_old_v1 as

    procedure proc_incr_load is
/******************************************************************************
   NAME:       proc_incr_load
   PURPOSE:    ETL Procedure for data refresh in Product table ICSR_CASE_PER_LINE
   AUTHOR:     Ritu
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   6.0        2025/05/29  UKS      1.HLP-13253:Updated code to add following columns for African UNION
                                    1)INCIDENT_DRUG_WHODD_CODE_PRIMARY,              
                                    2)INCIDENT_DRUG_WHODD_NAME_PRIMARY,       
                                    3)INCIDENT_DRUG_WHODD_PRODTYPE_PRIMARY,      
                                    4)INCIDENT_DRUG_WHODD_ATC_CODE_PRIMARY,     
                                    5)INCIDENT_DRUG_WHODD_ATC_NAME_PRIMARY,      
                                    6)INCIDENT_DRUG_WHODD_SUSPECTS_D,       
                                    7)INCIDENT_DRUG_WHODD_CONMED_D,      
                                    8)INCIDENT_DRUG_WHODD_INTERACTING_D,     
                                    9)INCIDENT_DRUG_WHODD_NOTADMIN_D
   5.0        2025/01/24  UKS      1.HLP-12189:Updated logic for fields Events Nonserious D1 & Event Nonserious Pt D1
   4.0        2025/01/13  HB       1.HLP-11396 Updated the logic for Event_Adjudication_Result column.
   3.0        2025/01/13  HB       1.HLP-10961 Updated the logic for case_intake_id column pass master_id insted of linked_master_id
   2.0        2025/01/13  UKS      1.HLP-11087: modified logic for columns
                                        1)incident_drug_coded_title_conmeds_d
                                        2)incident_drug_coded_title_interacting_d
   1.0        2024/07/16  Ritu     1. Created this Procedure

******************************************************************************/
        v_db_object     varchar2(4000) := 'PKG_MART_CASE_PER_LINE_IMPORT.PROC_INCR_LOAD';
--        TYPE master_list IS
--            TABLE OF HALO.master_data%rowtype;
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
        cursor master_id_list (
            p_entity_id number
        ) is
        select
            master_id,
            revision,
            entity_id
        from
--            halo.dimension_refresh
            halo.gom_process_master
        where
            master_coreprocess = 1;
--            AND last_modified_date >= v_last_run;
    begin
        gom_set_session_tz;
        for enty_data in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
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

--        BEGIN
--            SELECT
--                TO_TIMESTAMP(value)
--            INTO v_last_run
--            FROM
--                halo.dimension_configuration
--            WHERE
--                parameter = 'CASE_LINE_LAST_RUN'
--                AND ENTITY_ID = enty_data.ENTITY_ID;
--        EXCEPTION
--        WHEN NO_DATA_FOUND THEN
--          INSERT INTO halo.dimension_configuration
--                (PARAMETER, VALUE, ENTITY_ID) VALUES ('CASE_LINE_LAST_RUN', TO_CHAR((CURRENT_TIMESTAMP-INTERVAL '10' YEAR), 'DD-MM-YY HH24:MI:SS'),enty_data.ENTITY_ID)
--                RETURNING CURRENT_TIMESTAMP-INTERVAL '10' YEAR INTO V_LAST_RUN;
--            WHEN OTHERS THEN
--                proc_mart_error_log('ERROR WHILE FETCHING LAST RUN DATE FROM dimension_configuration TABLE '
--                                                                || ' '
--                                                                || sqlerrm
--                                                                || ' '
--                                                                || sqlcode
--                                                                || ' '
--                                                                || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);
--
--                RETURN;
--        END;
--    --SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
--        BEGIN
--            SELECT
--                --TO_TIMESTAMP(to_char(systimestamp, 'DD-MM-YY HH:MI:SS AM'))
----TO_TIMESTAMP(to_char(systimestamp, 'DD-MM-YY HH:MI:SS AM'))
--systimestamp
--		   INTO v_current_run
--            FROM
--                dual;
--
--        EXCEPTION
--            WHEN OTHERS THEN
--                proc_mart_error_log('ERROR WHILE FETCHING CURRENT DATE '
--                                                                || ' '
--                                                                || sqlerrm
--                                                                || ' '
--                                                                || sqlcode
--                                                                || ' '
--                                                                || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);
--
--                RETURN;
--        END;
    /***********************START OF MERGE************/
            proc_mart_activity_log('ACTIVITY STATUS : START INCREMENTAL for ' || v_db_object, enty_data.entity_id);
            open master_id_list(enty_data.entity_id);
            loop
                fetch master_id_list
                bulk collect into v_master_list limit fetch_size;
                --LIMIT fetch_size;
       -- EXIT WHEN MASTER_ID_LIST%NOTFOUND;
                exit when v_master_list.count = 0;
                begin
                    forall indx in v_master_list.first..v_master_list.last save exceptions
                        merge into halo.icsr_case_per_line tgt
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
                                         and incident_listedness_d in ( 'UNLISTED', 'UNKNOWN' ) then
                                        'SUSAR'
                                    else
                                        'Non-SUSAR'
                                end                               as susar_d,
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
                                udi_di,
                                dev_class_mdd,
                                dev_class_ivdd,
                                dev_class_mdr,
                                dev_class_ivdr,
                                dev_type,
                                udi_di_basic,
                                nomenclature_code,
                                model_num,
                                serial_num,
                                lot_batch_num,
                                dev_mfr_date,
                                dev_returned_to_mfr,
                                implant_facility_name,
                                implanted_date_from,
                                br_implant_surgeon,
                                dev_implant_reason,
                                explant_facility_name,
                                explanted_date_from,
                                br_explant_surgeon,
                                explant_indication,
                                implant_leftright,
                                implant_filler,
                                implant_profile,
                                implant_volume,
                                incision_site,
                                muscle_placement,
                                certifying_auth,
                                certifying_auth_num,
                                num_patients_involved,
                                dev_event_desc,
                                prelim_analysis,
                                root_causes,
                                corrective_action,
                                final_comments_narrative,
                                annex_e,
                                annex_f,
                                annex_a,
                                annex_g,
                                entity_id,
                                incident_drug_whodd_code_primary,
                                substr(name_code,
                                       1,
                                       instr(name_code, '@') - 1) as incident_drug_whodd_name_primary,
                                substr(name_code,
                                       instr(name_code, '@') + 1) as incident_drug_whodd_product_code_primary,
                                atc_code,
                                atc_name,
                                incident_drug_whodd_name_primary1,
                                incident_drug_whodd_name_primary2,
                                incident_drug_whodd_name_primary3,
                                incident_drug_whodd_name_primary4
                            from
                                (
                                    select
                                        gpm.master_id                                            as incident_master_id,
                                        (
                                            select
                                                gpm1.master_title
                                            from
                                                halo.gom_process_master gpm1
                                            where
                                                    nvl(gpm1.master_deactivated, 0) = 0
                                                and gpm1.current_revision = 1
                                                and gpm1.master_id = gpm.master_orgentity_id
                                        )                                                        as master_orgentity_id,
                                        gpm.master_title                                         as master_title,
                                        (
                                            select
                                                listagg(distinct gpml.master_id, '; ' on overflow truncate '...' without count) within
                                                group(
                                                order by
                                                    gpml.linked_master_id
                                                )
                                            from
                                                halo.gom_process_master_linked_records gpml
                                            where
                                                    gpml.linked_master_id = gpm.master_id --gpml.master_id = gpm.master_id -  HLP 10961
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
                                                )
                                        )                                                        as case_intake_id,
                                        gpm.revision                                             as record_revision,
                                        (
                                            select
                                                gwf1.wf_name
                                            from
                                                halo.gom_wf gwf1
                                            where
                                                gwf1.wf_id = gpm.master_wf_id
--                                                AND gwf1.entity_id = gpm.entity_id
                                        )                                                        as workflow,
                                        decode(gpm.master_workflow_complete, 0, 'No', 'Yes')     as revision_complete,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 503
                                                and lk.lv_numval1 = gec.c_1_8_2
                                        )                                                        as incident_sender_firstsender,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 505
                                                and lk.lv_numval1 = gec.c_3_1
                                        )                                                        as incident_sender_type,
                                        gec.c_3_2                                                as incident_sender_organisation,
                                        case
                                            when gwti.wf_task_instance_completed = 0 then
                                                (
                                                    select
                                                        gwt.wf_task_name
                                                    from
                                                        halo.gom_wf_tasks gwt
                                                    where
                                                        gwt.wf_task_id = gwti.wf_task_instance_taskid
--                                                        AND gwt.entity_id = gpm.entity_id
                                                )
                                            else
                                                'COMPLETED'
                                        end                                                      as current_workflow_state,
                                        (
                                            select
                                                gu.usergroup_name
                                            from
                                                halo.gom_wf_tasks   gwt,
                                                halo.gom_usergroups gu
                                            where
                                                    gwt.wf_task_assignment_1 = gu.usergroup_id
                                                and gwt.wf_task_id = gwti.wf_task_instance_taskid
--                                                AND gpm.entity_id = gwt.entity_id
                                        )                                                        as assigned_group,
                                        gpm.master_user_id                                       as assigned_user,
                                        to_char(gwti.wf_task_instance_dueby, 'DD-MON-YYYY')      as incident_wf_task_due_date,
                                        to_char(gpm.master_duedate, 'DD-MON-YYYY')               as workflow_due_date,
                                        to_char(gpm.last_modified_date, 'DD-MON-YYYY')           as incident_last_modified_date,
                                        decode(gpm.master_deactivated, 1, 'YES', 'NO')           as record_revision_deactivated,
                                        gec.c_1_11_1                                             as incident_sender_nullification,
                                        gec.c_1_11_2                                             as incident_sender_nullification_reason
                                        ,
                                        gpm.master_priority                                      as incident_priority,
                                        gec.c_1_1                                                as incident_sender_unique_report_id,
                                        decode(gec.invalid_case, 1, 'YES', 'NO')                 as incident_nonvalid_flag,
                                        gpm.source_system_ref                                    as incident_company_number,
                                        gec.c_1_8_1                                              as incident_sender_wwucid,
                                        (
                                            select
                                                glv.lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    glv.lv_refid = 500
                                                and glv.lv_numval1 = gec.c_1_3
                                        )                                                        as incident_report_type,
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
                                                                to_char(to_date(gec.c_1_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(gec.c_1_5) = 6  then
                                                                to_char(to_date(gec.c_1_5, 'YYYYMM'), 'MON-YYYY')
                                                            when length(gec.c_1_5) = 4  then
                                                                to_char(to_date(gec.c_1_5, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end
                                        )                                                        as incident_latest_receipt_date,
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
                                                                to_char(to_date(gec.c_1_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(gec.c_1_4) = 6  then
                                                                to_char(to_date(gec.c_1_4, 'YYYYMM'), 'MON-YYYY')
                                                            when length(gec.c_1_4) = 4  then
                                                                to_char(to_date(gec.c_1_4, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end
                                        )                                                        as incident_first_receipt_date,
                                        to_char(gpm.master_createtime, 'DD-MON-YYYY HH24:MM:SS') as record_createtime,
                                        gpm.master_created_by                                    as incident_record_created_by_user,
                                        gwti.wf_task_instance_login_user_id                      as last_task_completed_user,
                                        case
                                            when gpm.master_wf_id != 901 then
                                                to_char(gec.c_1_2, 'DD-MON-YYYY')
                                            else
                                                (
                                                    select
                                                        listagg(distinct to_char(gme2c.c_1_2, 'DD-MON-YYYY'),
                                                                         '; ' on overflow truncate '...' without count) within group(
                                                        order by
                                                            gme2c.master_id
                                                        )  --changed( add truncate)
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
                                        end                                                      as affiliate_incident_creation_date_d
                                        ,
                                        gec.c_1_7                                                as incident_expedited_report_criteriafulfilled
                                        ,
                                        (
                                            select
                                                glv.lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    glv.lv_refid = 506
                                                and glv.lv_numval1 = gec.c_5_4
                                        )                                                        as incident_study_type,
                                        gec.c_5_3                                                as incident_study_number,
                                        (
                                            select
                                                listagg(c_5_1_r_2
                                                        || ': '
                                                        || c_5_1_r_1, '; ' on overflow truncate '...' without count) within group(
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
                                        )                                                        as incident_study_reg_number_d,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    lv_refid = 102573
                                                and lv_numval1 = gec.study_arm
                                        )                                                        as incident_study_arm,
                                        decode(geh.case_ser_calculated, 'Serious', 'Yes', 'No')  as incident_seriousness,
                                        case
                                            when nvl((
                                                select
                                                    max(
                                                        case
                                                            when upper(gee.e_i_3_2a) = 'TRUE' then
                                                                1
                                                            when upper(gee.e_i_3_2b) = 'TRUE' then
                                                                1
                                                            else
                                                                0
                                                        end
                                                    )
                                                from
                                                    halo.gom_e2br3_e gee
                                                where
                                                        gee.master_id = gpm.master_id
                                                    and gee.revision = gpm.revision
                                                    and gee.entity_id = gpm.entity_id
                                                group by
                                                    gee.master_id,
                                                    gee.revision
                                            ),
                                                     0) = 1 then
                                                'Yes'
                                            else
                                                'NO'
                                        end                                                      as incident_seriousness_fatal_life_threatening_d
                                        ,
                                        decode(
                                            nvl((
                                                select
                                                    max(
                                                        case
                                                            when upper(gee.e_i_3_2a) = 'TRUE' then
                                                                2
                                                            when upper(gee.e_i_3_2b) = 'TRUE' then
                                                                2
                                                            when upper(gee.e_i_3_2c) = 'TRUE' then
                                                                1
                                                            when upper(gee.e_i_3_2d) = 'TRUE' then
                                                                1
                                                            when upper(gee.e_i_3_2e) = 'TRUE' then
                                                                1
                                                            when upper(gee.e_i_3_2f) = 'TRUE' then
                                                                1
                                                            else
                                                                0
                                                        end
                                                    )
                                                from
                                                    halo.gom_e2br3_e gee
                                                where
                                                        gee.master_id = gpm.master_id
                                                    and gee.revision = gpm.revision
                                                    and gee.entity_id = gpm.entity_id
                                            ),
                                                0),
                                            2,
                                            'SERIOUS (F-LT)',
                                            1,
                                            'SERIOUS (NON-F-LT)',
                                            'NON-SERIOUS'
                                        )                                                        as incident_seriousness_d1,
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
                                        )                                                        as incident_listedness_d,
                                        gec.causality_assessment                                 as incident_causality_assessment,
    -- null                                                         AS susar_d,
                                        decode(
                                            nvl((
                                                select
                                                    max(
                                                        case
                                                            when upper(gee.e_i_8) = 'TRUE' then
                                                                1
                                                            else
                                                                0
                                                        end
                                                    )
                                                from
                                                    halo.gom_e2br3_e gee
                                                where
                                                        gee.master_id = gpm.master_id
                                                    and gee.revision = gpm.revision
                                                    and gee.entity_id = gpm.entity_id
                                            ),
                                                0),
                                            1,
                                            'Yes',
                                            'No'
                                        )                                                        as incident_event_medical_confirmation_d
                                        ,
                                        (
                                            select
                                                listagg(distinct glv.lv_charval1, '; ' on overflow truncate '...' without count) within
                                                group(
                                                order by
                                                    gee.seq_num
                                                )
                                            from
                                                halo.gom_lv      glv,
                                                halo.gom_e2br3_e gee
                                            where
                                                    gee.master_id = gpm.master_id
                                                and gee.revision = gpm.revision
                                                and gee.entity_id = gpm.entity_id
                                                and glv.lv_charval2 = gee.e_i_9
                                                and glv.lv_refid = 1
                                            group by
                                                gee.master_id,
                                                gee.revision
                                        )                                                        as incident_event_country_occurred,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    ge2c2r.c_2_r_3 = lk.lv_charval2
                                                and lk.lv_refid = 1
                                        )                                                        as incident_reporter_country,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    ge2c2r.c_2_r_4 = to_char(lk.lv_numval1)
                                                and lk.lv_refid = 507
                                        )                                                        as incident_reporter_qualification,
                                        ge2c2r.c_2_r_2_1                                         as incident_reporter_organisation,
                                        decode(gec.hcpreported, 0, 'NO', 1, 'YES',
                                               2, 'NA', 3, 'UNKNOWN', null)                      as incident_reporter_hcp_reported,
                                        ge2b3d.d_1                                               as incident_patient_full_name,
                                        ge2b3d.d_2_2a                                            as incident_patient_age,
                                        (
                                            select
                                                lk.lv_charval2
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 508
                                                and to_char(lk.lv_charval1) = ge2b3d.d_2_2b
                                        )                                                        as incident_patient_age_unit,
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
                                        )                                                        as incident_patient_gender,
                                        ge2b3d.d_1_1_4                                           as incident_patient_investigation_id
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
                                        end                                                      as incident_patient_birth_date,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 510
                                                and lk.lv_numval1 = ge2b3d.d_2_3
                                        )                                                        as incident_patient_age_group,
                                        decode(ge2b3d.is_pregnant, 1, 'Yes', 0, 'No',
                                               null)                                             as incident_patient_is_pregnant_flag
                                               ,
                                        (
                                            select
                                                listagg(d_2_2_1a
                                                        || ' '
                                                        || lk.lv_charval2, '' on overflow truncate '...' without count) within group(
                                                order by
                                                    ged.id
                                                )
                                            from
                                                halo.gom_e2br3_d ged,
                                                halo.gom_lv      lk
                                            where
                                                    ged.master_id = gpm.master_id
                                                and ged.revision = gpm.revision
--                                                AND ged.entity_id = gpm.entity_id
                                                and lk.lv_refid = 516
                                                and to_char(lk.lv_charval1) = ged.d_2_2_1b
                                            group by
                                                ged.master_id,
                                                ged.revision
                                        )                                                        as incident_patient_pregnancy_gestation_period_event_d
                                        ,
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
                                                            to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                            )
                                                        when length(ge2b3d.d_9_1) = 6  then
                                                            to_char(to_date(ge2b3d.d_9_1, 'YYYYMM'), 'MON-YYYY')
                                                        when length(ge2b3d.d_9_1) = 4  then
                                                            to_char(to_date(ge2b3d.d_9_1, 'YYYY'), 'YYYY')
                                                    end
                                            else
                                                null
                                        end                                                      as incident_patient_death_date,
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
--                                               'No')
                                        (
                                            select
                                                lv_charval2
                                            from
                                                halo.gom_lv lk
                                            where
                                                lk.lv_refid in ( 502, 501 )
                                                and lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
                                        )                                                        as incident_patient_autopsy_flag,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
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
                                        )                                                        as incident_patient_death_cause_reported_meddra_llt_d
                                        ,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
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
                                        )                                                        as incident_patient_death_cause_determined_meddra_llt_d
                                        ,  --solved doubt( table name should be d_9_4_r )
                                        ge2b3d.d_7_2                                             as incident_patient_medcial_history_description
                                        ,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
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
                                        )                                                        as incident_patient_medical_history_meddra_code
                                        ,
                                        (
                                            select
                                                listagg(ged81r.d_8_r_1, '; ' on overflow truncate '...' without count) within group(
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
                                        )                                                        as incident_patient_drug_history_reported_drug
                                        ,
                                        ge23gk.g_k_2_2                                           as incident_drug_reported_name_primary_d
                                        ,
                                        (
                                            select
                                                pi.product_name_variation_display
                                            from
                                                     halo.map_reported_term m
                                                join halo.mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                                            where
                                                m.map_reported_term_id = ge23gk.map_reported_term_id
                                        )                                                        as incident_drug_coded_title_d,
                                        ge23gk.drug_name_override                                as incident_drug_coded_group_title_d
                                        ,
                                        (
                                            select
                                                listagg(gecgk23r.g_k_2_3_r_1, '; ' on overflow truncate '...' without count) within group
                                                (
                                                order by
                                                    gecgk23r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_2_3_r gecgk23r
                                            where
                                                    gecgk23r.master_id = gpm.master_id
                                                and gecgk23r.revision = gpm.revision
                                                and gecgk23r.entity_id = gpm.entity_id
                                                and ge23gk.id = gecgk23r.product_id
                                            group by
                                                gecgk23r.master_id,
                                                gecgk23r.revision
                                        )                                                        as incident_drug_substance_name,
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
                                                    end, '; ' on overflow truncate '...' without count) within group(  --updated in v0.4
                                                order by
                                                    gecgk23r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_2_3_r gecgk23r
                                            where
                                                    ge23gk.id = gecgk23r.product_id
                                                and gecgk23r.master_id = gpm.master_id
                                                and gecgk23r.revision = gpm.revision
                                                and gecgk23r.entity_id = gpm.entity_id
                                            group by
                                                gecgk23r.master_id,
                                                gecgk23r.revision
                                        )                                                        as incident_drug_substance_strength_value_d
                                        ,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_numval1 = ge23gk.g_k_1
                                                and lk.lv_refid = 514
                                        )                                                        as incident_drug_role,
                                        decode(
                                            upper(ge23gk.g_k_2_5),
                                            'FALSE',
                                            'NO',
                                            'TRUE',
                                            'YES'
                                        )                                                        as incident_drug_blinding_status,
                                        ge23gk.g_k_3_1                                           as incident_drug_authorisation_id,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    ge23gk.g_k_3_2 = lk.lv_charval2
                                                and lk.lv_refid = 1
                                        )                                                        as incident_drug_authorisation_country
                                        ,
                                        ge23gk.g_k_3_3                                           as incident_drug_authorisation_holder
                                        ,
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_9_1, '; ' on overflow truncate '...' without count) within group
                                                (  --updated in v0.4
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_pharm_form_description
                                        ,
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_9_2b, '; ' on overflow truncate '...' without count) within group
                                                (    --updated in v0.4
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and ge23gk.sort_order = 1
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_pharm_form_term_id,
                                        (
                                            select
                                                listagg(msar.admin_route_name, '; ' on overflow truncate '...' without count) within group
                                                (
                                                order by
                                                    msar.mpd_st_admin_route_id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r  gegk4r,
                                                halo.mpd_st_admin_route msar
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and ge23gk.sort_order = 1
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                                and gegk4r.g_k_4_r_10_1_codelist = msar.mpd_st_admin_route_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_dosage_roa_code_id,
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_10_1, '; ' on overflow truncate '...' without count) within group
                                                (
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_dosage_roa_textlisted
                                        ,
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
                                                    end, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_dose_d,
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
                                                    end, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_dose_interval_d,
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_7, '; ' on overflow truncate '...' without count) within group
                                                (
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_batch_num,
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
                                                                        gegk4r.g_k_4_r_5     --changed (added one more condition)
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
                                                    '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    ge23gk.id = gegk4r.product_id
                                                and gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_dosage_admin_start_end_date_d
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
                                                    '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk4r.id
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
                                        )                                                        as incident_drug_administration_duration_d
                                        ,
                                        (
                                            select
                                                listagg(gegk4r.g_k_4_r_8, ';' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk4r.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_4_r gegk4r
                                            where
                                                    gegk4r.master_id = gpm.master_id
                                                and gegk4r.revision = gpm.revision
                                                and gegk4r.product_id = ge23gk.id
                                                and gegk4r.entity_id = gpm.entity_id
                                            group by
                                                gegk4r.master_id,
                                                gegk4r.revision
                                        )                                                        as incident_drug_dose_description,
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
                                        )                                                        as incident_drug_dose_cumulative_d,
                                        (
                                            select
                                                lk.lv_charval1
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lk.lv_refid = 515
                                                and lk.lv_numval1 = ge23gk.g_k_8
                                        )                                                        as incident_drug_action_taken,
                                        (
                                            select
                                                listagg(lk.lv_charval2, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk1r_i.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_10_r gegk1r_i,
                                                halo.gom_lv             lk
                                            where
                                                    gegk1r_i.master_id = gpm.master_id
                                                and gegk1r_i.revision = gpm.revision
                                                and gegk1r_i.entity_id = gpm.entity_id
                                                and gegk1r_i.product_id = ge23gk.id
                                                and lk.lv_charval1 = gegk1r_i.g_k_10_r
                                                and lk.lv_refid = 606
                                            group by
                                                gegk1r_i.master_id,
                                                gegk1r_i.revision
                                        )                                                        as incident_drug_additional_info_code
                                        ,
                                        (
                                            select
                                                listagg(gegk7r_i.g_k_7_r_1, '; ' on overflow truncate '...' without count) within group
                                                (
                                                order by
                                                    gegk7r_i.id
                                                )
                                            from
                                                halo.gom_e2br3_g_k_7_r gegk7r_i
                                            where
                                                    gegk7r_i.master_id = gpm.master_id
                                                and gegk7r_i.revision = gpm.revision
                                                and gegk7r_i.entity_id = gpm.entity_id
                                                and gegk7r_i.product_id = ge23gk.id
                                            group by
                                                gegk7r_i.master_id,
                                                gegk7r_i.revision
                                        )                                                        as incident_drug_indication,
                                        (
                                            select
                                                listagg(mllt.llt_name
--            || ' (' || to_char (mllt.llt_code) || ')'
                                                , '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk7r_i.id
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_g_k_7_r     gegk7r_i
                                            where
                                                    gegk7r_i.master_id = gpm.master_id
                                                and gegk7r_i.revision = gpm.revision
                                                and gegk7r_i.entity_id = gpm.entity_id
                                                and mllt.llt_code = gegk7r_i.g_k_7_r_2b
                                                and mllt.meddra_version = gegk7r_i.g_k_7_r_2a
                                                and gegk7r_i.product_id = ge23gk.id
                                                and mllt.language_code = 'EN'
                                            group by
                                                gegk7r_i.master_id,
                                                gegk7r_i.revision
                                        )                                                        as incident_drug_indication_meddra_code
                                        ,
                                        (
                                            select
                                                listagg(gegk_i.g_k_2_2, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gegk_i.seq_num
                                                )
                                            from
                                                halo.gom_e2br3_g_k gegk_i
                                            where
                                                    gegk_i.master_id = gpm.master_id
                                                and gegk_i.revision = gpm.revision
                                                and gegk_i.entity_id = gpm.entity_id
                                                and gegk_i.sort_order != 1
                                                and gegk_i.g_k_1 = 1
                                            group by
                                                gegk_i.master_id,
                                                gegk_i.revision
                                        )                                                        as incident_drug_reported_name_other_suspect_d
                                        ,--updated in v0.4
                                        (
                                            select
                                                listagg(pi.product_name_variation_display, '; ' on overflow truncate '...' without count
                                                )
                                            from
                                                halo.gom_e2br3_g_k gegk_i, halo.map_reported_term m
                                                join halo.mpd_pi        pi on m.mpd_pi_id = pi.mpd_pi_id
                                            where
                                                    m.map_reported_term_id = gegk_i.map_reported_term_id
                                                and gegk_i.g_k_1 = 1
                                                and gegk_i.sort_order != 1
                                                and gegk_i.master_id = gpm.master_id
                                                and gegk_i.revision = gpm.revision
                                                and gegk_i.entity_id = gpm.entity_id
                                            group by
                                                gegk_i.master_id
                                        )                                                        as incident_drug_coded_title_other_suspect_d
                                        ,--updated in v0.4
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
--                                                AND gegk_i.sort_order != 1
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
                                        )                                                        as incident_drug_coded_title_conmeds_d
                                        ,--updated in v0.4
--                                        (
--                                            SELECT
--                                                LISTAGG(pi.product_name_variation_display, '; ' ON OVERFLOW TRUNCATE '...' WITHOUT COUNT
--                                                )  --updated in v0.4
--                                            FROM
--                                                halo.gom_e2br3_g_k gegk_i, halo.map_reported_term m
--                                                JOIN halo.mpd_pi        pi ON m.mpd_pi_id = pi.mpd_pi_id
--                                            WHERE
--                                                    m.map_reported_term_id = gegk_i.map_reported_term_id
--                                                AND gegk_i.g_k_1 = 3
--                                                AND gegk_i.sort_order != 1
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
                                                and gk.g_k_1 = 3
                                            group by
                                                gk.master_id
                                        )                                                        as incident_drug_coded_title_interacting_d
                                        , --updated in v0.4
                                        (
                                            select
                                                listagg(pi.product_name_variation_display, '; ' on overflow truncate '...' without count
                                                )  --updated in v0.4
                                            from
                                                halo.gom_e2br3_g_k gegk_i, halo.map_reported_term m
                                                join halo.mpd_pi        pi on m.mpd_pi_id = pi.mpd_pi_id
                                            where
                                                    m.map_reported_term_id = gegk_i.map_reported_term_id
                                                and gegk_i.g_k_1 = 4
                                                and gegk_i.sort_order != 1
                                                and gegk_i.master_id = gpm.master_id
                                                and gegk_i.revision = gpm.revision
                                                and gegk_i.entity_id = gpm.entity_id
                                            group by
                                                gegk_i.master_id,
                                                gegk_i.revision
                                        )                                                        as incident_drug_coded_title_notadmin_d
                                        , --updated in v0.4
                                        (
                                            select
                                                listagg(gee_i.e_i_1_2, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.gom_e2br3_e gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as incident_event_as_reported_d,
                                        (
                                            select
                                                listagg(mst.soc_name, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.meddra_soc_term mst,
                                                halo.gom_e2br3_e     gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mst.soc_code = gee_i.e_i_2_1b_soc_code
                                                and mst.meddra_version = gee_i.e_i_2_1a
                                                and mst.language_code = 'EN'
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as incident_event_meddra_soc_d,
                                        (
                                            select
                                                listagg(mpt.pt_name, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee.sort_order
                                                )
                                            from
                                                halo.gom_e2br3_e      gee,
                                                halo.meddra_pref_term mpt
                                            where
                                                    gee.master_id = gpm.master_id
                                                and gee.revision = gpm.revision
                                                and gee.entity_id = gpm.entity_id
                                                and mpt.pt_code = gee.e_i_2_1b_pt_code
                                                and mpt.meddra_version = gee.e_i_2_1a
                                                and mpt.language_code = 'EN'
                                            group by
                                                gee.master_id,
                                                gee.revision
                                        )                                                        as incident_event_meddra_pt_d,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee.sort_order
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_e           gee
                                            where
                                                    gee.master_id = gpm.master_id
                                                and gee.revision = gpm.revision
                                                and gee.entity_id = gpm.entity_id
                                                and mllt.llt_code = gee.e_i_2_1b
                                                and mllt.meddra_version = gee.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gee.master_id,
                                                gee.revision
                                        )                                                        as incident_event_meddra_llt_d,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee.sort_order
                                                )
                                            from
                                                halo.gom_e2br3_e           gee,
                                                halo.meddra_low_level_term mllt
                                            where
                                                    gee.master_id = gpm.master_id
                                                and gee.revision = gpm.revision
                                                and ( upper(gee.e_i_3_2a) = 'TRUE'
                                                      or upper(gee.e_i_3_2b) = 'TRUE' )
                                                and mllt.llt_code = gee.e_i_2_1b
                                                and mllt.meddra_version = gee.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gee.master_id,
                                                gee.revision
                                        )                                                        as fatal_lt_events_llt_d,
                                        (
                                            select
                                                listagg(mpt.pt_name, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee.sort_order
                                                )
                                            from
                                                halo.gom_e2br3_e      gee,
                                                halo.meddra_pref_term mpt
                                            where
                                                    gee.master_id = gpm.master_id
                                                and gee.revision = gpm.revision
                                                and gee.entity_id = gpm.entity_id
                                                and ( upper(gee.e_i_3_2a) = 'TRUE'
                                                      or upper(gee.e_i_3_2b) = 'TRUE' )
                                                and mpt.pt_code = gee.e_i_2_1b_pt_code
                                                and mpt.meddra_version = gee.e_i_2_1a
                                                and mpt.language_code = 'EN'
                                            group by
                                                gee.master_id,
                                                gee.revision
                                        )                                                        as fatal_lt_events_pt_d,
                                        (
                                            select
                                                listagg(mllt.llt_name
                                                        || ': '
                                                        ||
                                                        case
                                                            when upper(e_i_3_2a) = 'TRUE'
                                                                 or upper(e_i_3_2b) = 'TRUE'
                                                                 or upper(e_i_3_2c) = 'TRUE'
                                                                 or upper(e_i_3_2d) = 'TRUE'
                                                                 or upper(e_i_3_2e) = 'TRUE'
                                                                 or upper(e_i_3_2f) = 'TRUE' then
                                                                'YES'
                                                            else
                                                                'NO'
                                                        end,
                                                        '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_e           gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mllt.llt_code = gee_i.e_i_2_1b
                                                and mllt.meddra_version = gee_i.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as event_seriousness_d1,
                                        (
                                            select
                                                listagg(mpt.pt_name
                                                        || ': '
                                                        ||
                                                        case
                                                            when upper(e_i_3_2a) = 'TRUE'
                                                                 or upper(e_i_3_2b) = 'TRUE'
                                                                 or upper(e_i_3_2c) = 'TRUE'
                                                                 or upper(e_i_3_2d) = 'TRUE'
                                                                 or upper(e_i_3_2e) = 'TRUE'
                                                                 or upper(e_i_3_2f) = 'TRUE' then
                                                                'YES'
                                                            else
                                                                'NO'
                                                        end,
                                                        '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.meddra_pref_term mpt,
                                                halo.gom_e2br3_e      gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mpt.pt_code = gee_i.e_i_2_1b
                                                and mpt.meddra_version = gee_i.e_i_2_1a
                                                and mpt.language_code = 'EN'
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as event_seriousness_pt_d1,
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when upper(e_i_3_2a) = 'TRUE'
                                                             or upper(e_i_3_2b) = 'TRUE'
                                                             or upper(e_i_3_2c) = 'TRUE'
                                                             or upper(e_i_3_2d) = 'TRUE'
                                                             or upper(e_i_3_2e) = 'TRUE'
                                                             or upper(e_i_3_2f) = 'TRUE' then
                                                            mllt.llt_name
                                                    end,
                                                    '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_e           gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mllt.llt_code = gee_i.e_i_2_1b
                                                and mllt.meddra_version = gee_i.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as events_serious_d1,
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when upper(e_i_3_2a) = 'TRUE'
                                                             or upper(e_i_3_2b) = 'TRUE'
                                                             or upper(e_i_3_2c) = 'TRUE'
                                                             or upper(e_i_3_2d) = 'TRUE'
                                                             or upper(e_i_3_2e) = 'TRUE'
                                                             or upper(e_i_3_2f) = 'TRUE' then
                                                            mpt.pt_name
                                                    end,
                                                    '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.meddra_pref_term mpt,
                                                halo.gom_e2br3_e      gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mpt.pt_code = gee_i.e_i_2_1b_pt_code
                                                and mpt.meddra_version = gee_i.e_i_2_1a
                                                and mpt.language_code = 'EN'
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as event_serious_pt_d1,
                                        (
                                            select
                                                listagg(
                                                    case --changed as per HLP 12189
                                                        when(upper(e_i_3_2a) is null
                                                             or upper(e_i_3_2a) = 'NI')
                                                            and(upper(e_i_3_2b) is null
                                                                or upper(e_i_3_2b) = 'NI')
                                                            and(upper(e_i_3_2c) is null
                                                                or upper(e_i_3_2c) = 'NI')
                                                            and(upper(e_i_3_2d) is null
                                                                or upper(e_i_3_2d) = 'NI')
                                                            and(upper(e_i_3_2e) is null
                                                                or upper(e_i_3_2e) = 'NI')
                                                            and(upper(e_i_3_2f) is null
                                                                or upper(e_i_3_2f) = 'NI')
--                                                           WHEN (upper(e_i_3_2a) <> 'TRUE')
--                                                         AND (upper(e_i_3_2b) <> 'TRUE')
--                                                         AND (upper(e_i_3_2c) <> 'TRUE')
--                                                         AND (upper(e_i_3_2d) <> 'TRUE')
--                                                         AND (upper(e_i_3_2e) <> 'TRUE')
--                                                         AND (upper(e_i_3_2f) <> 'TRUE')
                                                                 then
                                                            mllt.llt_name
                                                    end,
                                                    '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_e           gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mllt.llt_code = gee_i.e_i_2_1b
                                                and mllt.meddra_version = gee_i.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as events_nonserious_d1,
                                        (
                                            select
                                                listagg(
                                                    case --changed as per HLP 12189
                                                        when(upper(e_i_3_2a) is null
                                                             or upper(e_i_3_2a) = 'NI')
                                                            and(upper(e_i_3_2b) is null
                                                                or upper(e_i_3_2b) = 'NI')
                                                            and(upper(e_i_3_2c) is null
                                                                or upper(e_i_3_2c) = 'NI')
                                                            and(upper(e_i_3_2d) is null
                                                                or upper(e_i_3_2d) = 'NI')
                                                            and(upper(e_i_3_2e) is null
                                                                or upper(e_i_3_2e) = 'NI')
                                                            and(upper(e_i_3_2f) is null
                                                                or upper(e_i_3_2f) = 'NI') then
                                                            mpt.pt_name
                                                    end,
                                                    '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.meddra_pref_term mpt,
                                                halo.gom_e2br3_e      gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mpt.pt_code = gee_i.e_i_2_1b_pt_code
                                                and mpt.meddra_version = gee_i.e_i_2_1a
                                                and mpt.language_code = 'EN'
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as event_nonserious_pt_d1,
                                        nvl((
                                            select
                                                listagg(
                                                    case
                                                        when mllt.llt_name is not null
                                                             and lk.lv_charval1 is not null then
                                                            mllt.llt_name
                                                            || ': '
                                                            || lk.lv_charval1
                                                        else
                                                            'Unknown'
                                                    end, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.gom_e2br3_e           gee_i,
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_lv                lk
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                                and mllt.llt_code = gee_i.e_i_2_1b
                                                and mllt.meddra_version = gee_i.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                                and lk.lv_numval1 = gee_i.e_i_7
                                                and lk.lv_refid = 519
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        ),
                                            'Unknown')                                           as incident_event_outcome_d,
                                        (
                                            select
                                                min(
                                                    case
                                                        when upper(gee_i.e_i_4) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                                   'NASK', 'NINF', 'PINF') then
                                                            gee_i.e_i_4
                                                        when regexp_like(gee_i.e_i_4,
                                                                         '^[[:digit:]]+$') then
                                                                case
                                                                    when length(gee_i.e_i_4) = 8  then
                                                                        to_char(to_date(gee_i.e_i_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                                    when length(gee_i.e_i_4) = 14 then
                                                                        to_char(to_date(gee_i.e_i_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                        )
                                                                    when length(gee_i.e_i_4) = 6  then
                                                                        to_char(to_date(gee_i.e_i_4, 'YYYYMM'), 'MON-YYYY')
                                                                    when length(gee_i.e_i_4) = 4  then
                                                                        to_char(to_date(gee_i.e_i_4, 'YYYY'), 'YYYY')
                                                                end
                                                        else
                                                            null
                                                    end
                                                )
                                            from
                                                halo.gom_e2br3_e gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as incident_event_start_date_d,
                                        (
                                            select
                                                case
                                                    when max(
                                                        case
                                                            when gee_i.e_i_7 not in(5, 4, 1) then
                                                                1
                                                            else
                                                                0
                                                        end
                                                    ) = 0 then
                                                        max(
                                                            case
                                                                when regexp_like(gee_i.e_i_5,
                                                                                 '^[[:digit:]]+$') then
                                                                        case
                                                                            when length(gee_i.e_i_5) = 8  then
                                                                                to_char(to_date(gee_i.e_i_5, 'YYYYMMDD'), 'DD-MON-YYYY'
                                                                                )
                                                                            when length(gee_i.e_i_5) = 14 then
                                                                                to_char(to_date(gee_i.e_i_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                                )
                                                                            when length(gee_i.e_i_5) = 6  then
                                                                                to_char(to_date(gee_i.e_i_5, 'YYYYMM'), 'MON-YYYY')
                                                                            when length(gee_i.e_i_5) = 4  then
                                                                                to_char(to_date(gee_i.e_i_5, 'YYYY'), 'YYYY')
                                                                        end
                                                                else
                                                                    null
                                                            end
                                                        )
                                                    else
                                                        'Ongoing'
                                                end
                                            from
                                                halo.gom_e2br3_e gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as incident_event_stop_date_d,
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gee_i.e_i_intensity is not null then
                                                            gee_i.e_i_intensity
                                                        else
                                                            'Unknown'
                                                    end, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    gee_i.sort_order
                                                )
                                            from
                                                halo.gom_e2br3_e gee_i
                                            where
                                                    gee_i.master_id = gpm.master_id
                                                and gee_i.revision = gpm.revision
                                                and gee_i.entity_id = gpm.entity_id
                                            group by
                                                gee_i.master_id,
                                                gee_i.revision
                                        )                                                        as incident_event_intensity,
                                        geh.h_1                                                  as incident_narrative,
                                        geh.h_4                                                  as incident_sender_comments,
                                        (
                                            select
                                                listagg(gpmxk.keyword, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    id
                                                )
                                            from
                                                halo.gom_process_master_x_keywords gpmxk
                                            where
                                                    upper(gpmxk.context) = 'TAG'
                                                and gpm.master_id = gpmxk.master_id
                                                and gpmxk.entity_id = gpm.entity_id
                                            group by
                                                gpmxk.master_id
                                        )                                                        as keyword,
                                        (
                                            select
                                                listagg(gpmxk.keyword, '; ' on overflow truncate '...' without count)
                                            from
                                                halo.gom_process_master_x_keywords gpmxk
                                            where
                                                    upper(gpmxk.context) = 'CLASSIFICATION'
                                                and gpmxk.master_id = gpm.master_id
                                                and gpmxk.entity_id = gpm.entity_id
                                            group by
                                                gpmxk.master_id
                                        )                                                        as keyword_classification,
                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gec191.c_1_9_1_r_2 is null then
                                                            null
                                                        else
                                                            gec191.c_1_9_1_r_1
                                                            || ': '
                                                            || gec191.c_1_9_1_r_2
                                                    end, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    id
                                                )
                                            from
                                                halo.gom_e2br3_c_1_9_1_r gec191
                                            where
                                                    gpm.master_id = gec191.master_id
                                                and gpm.revision = gec191.revision
                                                and gec191.entity_id = gpm.entity_id
                                            group by
                                                gec191.master_id,
                                                gec191.revision
                                        )                                                        as incident_case_identifier_d,
                                        (
                                            select
                                                listagg(gec11.c_1_10_r, '; ' on overflow truncate '...' without count) within group(
                                                order by
                                                    id
                                                )
                                            from
                                                halo.gom_e2br3_c_1_10_r gec11
                                            where
                                                    gpm.master_id = gec11.master_id
                                                and gpm.revision = gec11.revision
                                                and gec11.entity_id = gpm.entity_id
                                            group by
                                                gec11.master_id,
                                                gec11.revision
                                        )                                                        as incident_linked_report,
--         HLP-11396 Updated logic for Event_adjudication_Result

                                        (
                                            select
                                                listagg(
                                                    case
                                                        when gea.event_pt is null then
                                                            null
                                                        else
                                                            e2br3.e_i_1_2
                                                            || ': '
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
                                                            || gea.event_adjudication_result
                                                    end, '; ' on overflow truncate)
                                            from
                                                     halo.gom_event_adjudication gea
                                                join halo.gom_e2br3_e e2br3 on e2br3.master_id = gea.master_id
                                                                               and e2br3.revision = gea.revision
--                                                    and e2br3.E_I_2_1B = gea.event_pt
                                                                               and e2br3.e_i_2_1b_pt_code = gea.event_pt
                                            where
                                                    gpm.master_id = gea.master_id
                                                and gpm.revision = gea.revision
                                                and gpm.entity_id = gea.entity_id
                                        )                                                        as incident_event_adjudication_result_d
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
                                        ,
                                        g_k_device.udi_di                                        as udi_di,
                                        g_k_device.dev_class_mdd                                 as dev_class_mdd,
                                        g_k_device.dev_class_ivdd                                as dev_class_ivdd,
                                        g_k_device.dev_class_mdr                                 as dev_class_mdr,
                                        g_k_device.dev_class_ivdr                                as dev_class_ivdr,
                                        g_k_device.dev_type                                      as dev_type,
                                        g_k_device.udi_di_basic                                  as udi_di_basic,
                                        g_k_device.nomenclature_code                             as nomenclature_code,
                                        g_k_device.model_num                                     as model_num,
                                        g_k_device.serial_num                                    as serial_num,
                                        g_k_device.lot_batch_num                                 as lot_batch_num,
                                        to_char(g_k_device.dev_mfr_date, 'DD-MON-YYYY')          as dev_mfr_date,
                                        decode(g_k_device.dev_returned_to_mfr, null, 'N', 'Y')   as dev_returned_to_mfr,
                                        g_k_device.implant_facility_name                         as implant_facility_name,
                                        to_char(g_k_device.implanted_date_from, 'DD-MON-YYYY')   as implanted_date_from,
                                        g_k_device.br_implant_surgeon                            as br_implant_surgeon,
                                        g_k_device.dev_implant_reason                            as dev_implant_reason,
                                        g_k_device.explant_facility_name                         as explant_facility_name,
                                        to_char(g_k_device.explanted_date_from, 'DD-MON-YYYY')   as explanted_date_from,
                                        g_k_device.br_explant_surgeon                            as br_explant_surgeon,
                                        g_k_device.explant_indication                            as explant_indication,
                                        g_k_device.implant_leftright                             as implant_leftright,
                                        g_k_device.implant_filler                                as implant_filler,
                                        g_k_device.implant_profile                               as implant_profile,
                                        g_k_device.implant_volume                                as implant_volume,
                                        g_k_device.incision_site                                 as incision_site,
                                        g_k_device.muscle_placement                              as muscle_placement,
                                        g_k_device.certifying_auth                               as certifying_auth,
                                        g_k_device.certifying_auth_num                           as certifying_auth_num,
                                        ge2b3d.num_patients_involved                             as num_patients_involved,
--                                        E2BR3_E.DEV_EVENT_DESC                                   AS DEV_EVENT_DESC
--                                            ,
                                        null                                                     as dev_event_desc,
                                        mfr_inv.prelim_analysis                                  as prelim_analysis,
                                        mfr_inv.root_causes                                      as root_causes,
                                        mfr_inv.corrective_action                                as corrective_action,
                                        mfr_inv.final_comments_narrative                         as final_comments_narrative,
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
                                        )                                                        as annex_e,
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
                                        )                                                        as annex_f,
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
                                        )                                                        as annex_a,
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
                                        )                                                        as annex_g,
                                        gpm.entity_id                                            as entity_id,
                                        ge23gk.whodrug_id                                        as incident_drug_whodd_code_primary,
                                        (
                                            case length(ge23gk.whodrug_id)
                                                when 35 then
                                                    (
                                                        select
                                                            drug_name
                                                            || '@'
                                                            || product_type_code
--        listagg(atc_names,';' on overflow truncate)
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
--        listagg(atc_names,';' on overflow truncate)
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
--        listagg(atc_names,';' on overflow truncate) 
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
--        listagg(atc_names,';' on overflow truncate)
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
--        listagg(atc_names,';' on overflow truncate)
                                                        from
                                                            wdd w
                                                        where
                                                                w.language_code = 'EN'
                                                            and ge23gk.whodrug_version = w.short_version
                                                            and ge23gk.whodrug_id = w.drug_code_l4
--              and w.drug_record_num is null
                                                    )
                                            end
                                        )                                                        as name_code,                                   
--(case length(ge23gk.whodrug_id)
--        when 35 
--        then (
--    
--        select listagg(atc_names,';' on overflow truncate) as atc_data
--              from wdd w 
--              where w.language_code = 'EN'
--              and ge23gk.whodrug_version = w.short_version
--              and ge23gk.whodrug_id = w.drug_code_l5)
--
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
--,
--null
                                        (
                                            select
                                                listagg(distinct a.atc_code, ';' on overflow truncate) within group(
                                                order by
                                                    a.whodd_c_atc_id asc
                                                )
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
                                        )                                                        as atc_code, 
--null
                                        (
                                            select
                                                listagg(distinct a.atc_text, ';' on overflow truncate) within group(
                                                order by
                                                    a.whodd_c_atc_id asc
                                                )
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
                                        )                                                        as atc_name,

--    CASE length(ge23gk.whodrug_id)
--        WHEN 6  THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_record_num
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l2 is null
--                                                  AND gk.g_k_1 = 1
--                                                  AND gk.sort_order <> 1
--                WHERE
--                        drug_record_num = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 10 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l3 is null
--                                                  AND gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 14 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l4 is null
--                                                  AND gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 24 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l4
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l5 is null
--                                                  AND gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
--                WHERE
--                        drug_code_l4 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 35 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l5
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
--                WHERE
--                        drug_code_l5 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        ELSE
--            NULL
--    END AS
                                        (
                                            select
                                                listagg(dd_name, ';' on overflow truncate)
                                            from
                                                (
                                                    select
                                                        drug_record_num
                                                        || ' ('
                                                        || drug_name
                                                        || ')' as dd_name
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_record_num
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l2 is null
                                                                                      and gk.g_k_1 = 1
                                                                                      and gk.sort_order <> 1
                                                    where
                                                            drug_record_num = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l2
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l2
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l3 is null
                                                                                      and gk.g_k_1 = 1
                                                                                      and gk.sort_order <> 1
                                                    where
                                                            drug_code_l2 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l3
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l3
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l4 is null
                                                                                      and gk.g_k_1 = 1
                                                                                      and gk.sort_order <> 1
                                                    where
                                                            drug_code_l3 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l4
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l4
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l5 is null
                                                                                      and gk.g_k_1 = 1
                                                                                      and gk.sort_order <> 1
                                                    where
                                                            drug_code_l4 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l5
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l5
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and gk.g_k_1 = 1
                                                                                      and gk.sort_order <> 1
                                                    where
                                                            drug_code_l5 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                )
                                        )                                                        incident_drug_whodd_name_primary1,

--    CASE length(ge23gk.whodrug_id)
--        WHEN 6  THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_record_num
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l2 is null
--                                                  AND gk.g_k_1 = 2
--                WHERE
--                        drug_record_num = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 10 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l3 is null
--                                                  AND gk.g_k_1 = 2
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 14 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l4 is null
--                                                  AND gk.g_k_1 = 2
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 24 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l4
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l5 is null
--                                                  AND gk.g_k_1 = 2
--                WHERE
--                        drug_code_l4 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 35 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l5
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND gk.g_k_1 = 2
--                WHERE
--                        drug_code_l5 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        ELSE
--            NULL
--    END AS 
                                        (
                                            select
                                                listagg(dd_name, ';' on overflow truncate)
                                            from
                                                (
                                                    select
                                                        drug_record_num
                                                        || ' ('
                                                        || drug_name
                                                        || ')' as dd_name
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_record_num
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l2 is null
                                                                                      and gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_record_num = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l2
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l2
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l3 is null
                                                                                      and gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l2 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l3
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l3
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l4 is null
                                                                                      and gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l3 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l4
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l4
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l5 is null
                                                                                      and gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l4 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l5
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l5
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and gk.g_k_1 = 2
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l5 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                )
                                        )                                                        as incident_drug_whodd_name_primary2
                                        ,

--    CASE length(ge23gk.whodrug_id)
--        WHEN 6  THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_record_num
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l2 is null
--                                                  AND gk.g_k_1 = 3
--                WHERE
--                        drug_record_num = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 10 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l3 is null
--                                                  AND gk.g_k_1 = 3
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 14 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l4 is null
--                                                  AND gk.g_k_1 = 3
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 24 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l4
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l5 is null
--                                                  AND gk.g_k_1 = 3
--                WHERE
--                        drug_code_l4 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 35 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l5
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND gk.g_k_1 = 3
--                WHERE
--                        drug_code_l5 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        ELSE
--            NULL
--    END AS
                                        (
                                            select
                                                listagg(dd_name, ';' on overflow truncate)
                                            from
                                                (
                                                    select
                                                        drug_record_num
                                                        || ' ('
                                                        || drug_name
                                                        || ')' as dd_name
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_record_num
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l2 is null
                                                                                      and gk.g_k_1 = 3
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_record_num = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l2
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l2
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l3 is null
                                                                                      and gk.g_k_1 = 3
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l2 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l3
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l3
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l4 is null
                                                                                      and gk.g_k_1 = 3
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l3 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l4
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l4
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l5 is null
                                                                                      and gk.g_k_1 = 3
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l4 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l5
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l5
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and gk.g_k_1 = 3
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l5 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                )
                                        )                                                        as incident_drug_whodd_name_primary3
                                        ,

--    CASE length(ge23gk.whodrug_id)
--        WHEN 6  THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_record_num
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l2 is null
--                                                  AND gk.g_k_1 = 4
--                WHERE
--                        drug_record_num = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 10 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l3 is null
--                                                  AND gk.g_k_1 = 4
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 14 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l2
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l4 is null
--                                                  AND gk.g_k_1 = 4
--                WHERE
--                        drug_code_l2 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 24 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l4
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND w.drug_code_l5 is null
--                                                  AND gk.g_k_1 = 4
--                WHERE
--                        drug_code_l4 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        WHEN 35 THEN
--            (
--                SELECT
--                    LISTAGG(drug_record_num
--                            || ' ('
--                            || drug_name
--                            || ')')
--                FROM
--                         wdd w
--                    JOIN halo.gom_e2br3_g_k gk ON gk.whodrug_id = w.drug_code_l5
--                                                  AND gk.whodrug_version = w.short_version
--                                                  AND gk.g_k_1 = 4
--                WHERE
--                        drug_code_l5 = ge23gk.whodrug_id
--                    AND short_version = ge23gk.whodrug_version
--                    AND gk.master_id = ge23gk.master_id
--                    AND gk.revision = ge23gk.revision
--            )
--        ELSE
--            NULL
--    END AS 
                                        (
                                            select
                                                listagg(dd_name, ';' on overflow truncate)
                                            from
                                                (
                                                    select
                                                        drug_record_num
                                                        || ' ('
                                                        || drug_name
                                                        || ')' as dd_name
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_record_num
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l2 is null
                                                                                      and gk.g_k_1 = 4
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_record_num = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l2
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l2
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l3 is null
                                                                                      and gk.g_k_1 = 4
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l2 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l3
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l3
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l4 is null
                                                                                      and gk.g_k_1 = 4
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l3 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l4
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l4
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and w.drug_code_l5 is null
                                                                                      and gk.g_k_1 = 4
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l4 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                    union all
                                                    select
                                                        drug_code_l5
                                                        || ' ('
                                                        || drug_name
                                                        || ')'
                                                    from
                                                             wdd w
                                                        join halo.gom_e2br3_g_k gk on gk.whodrug_id = w.drug_code_l5
                                                                                      and gk.whodrug_version = w.short_version
                                                                                      and gk.g_k_1 = 4
--                                                  AND gk.sort_order <> 1
                                                    where
                                                            drug_code_l5 = gk.whodrug_id
                                                        and short_version = gk.whodrug_version
                                                        and gk.master_id = gpm.master_id
                                                        and gk.revision = gpm.revision
                                                )
                                        )                                                        as incident_drug_whodd_name_primary4

    -- table joins
                                    from
                                        halo.gom_process_master   gpm
                                        left join halo.gom_e2br3_c          gec on gpm.master_id = gec.master_id
                                                                          and gpm.revision = gec.revision
                                                                          and gec.entity_id = gpm.entity_id
                                        left join halo.gom_wf_task_instance gwti on gpm.master_id = gwti.wf_task_processrecordid
                                                                                    and gpm.master_wf_id = gwti.wf_id
                                                                                    and gpm.revision = gwti.process_record_revision
                                                                                    and gwti.wf_task_instance_id in (
                                            select
                                                max(gwti2.wf_task_instance_id) wf_task_instance_id
                                            from
                                                halo.gom_wf_task_instance gwti2
                                            group by
                                                gwti2.wf_task_processrecordid, gwti2.process_record_revision
                                        )
                                                                                    and gwti.entity_id = gpm.entity_id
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
                                        left join halo.gom_e2br3_c_2_r      ge2c2r on gpm.master_id = ge2c2r.master_id
                                                                                 and gpm.revision = ge2c2r.revision
                                                                                 and ge2c2r.c_2_r_5 = 1
                                                                                 and ge2c2r.entity_id = gpm.entity_id
                                        left join halo.gom_e2br3_d          ge2b3d on gpm.master_id = ge2b3d.master_id
                                                                             and gpm.revision = ge2b3d.revision
                                                                             and ge2b3d.entity_id = gpm.entity_id
                                        left join halo.gom_e2br3_g_k        ge23gk on gpm.master_id = ge23gk.master_id
                                                                               and gpm.revision = ge23gk.revision
                                                                               and ge23gk.g_k_1 = 1
                                                                               and ge23gk.sort_order = 1
                                                                               and ge23gk.entity_id = gpm.entity_id
                                        left join halo.gom_e2br3_g_k_device g_k_device on gpm.master_id = g_k_device.master_id
                                                                                          and gpm.revision = g_k_device.revision
                                                                                          and gpm.entity_id = g_k_device.entity_id
                                        left join halo.gom_dev_mfr_inv      mfr_inv on gpm.master_id = mfr_inv.master_id
                                                                                  and gpm.revision = mfr_inv.revision
                                                                                  and gpm.entity_id = mfr_inv.entity_id
                                    where
--                                    gpm.master_id = 34848488
                                            gpm.master_coreprocess = 1
                                        and gpm.master_wf_id = 901
                                        and gpm.master_id = v_master_list(indx).master_id
                                        and gpm.revision = v_master_list(indx).revision
                                        and gpm.entity_id = enty_data.entity_id
                                ) a
                        ) src on ( src.incident_master_id = tgt.incident_master_id
                                   and src.record_revision = tgt.record_revision )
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
                            tgt.udi_di = src.udi_di,
                            tgt.dev_class_mdd = src.dev_class_mdd,
                            tgt.dev_class_ivdd = src.dev_class_ivdd,
                            tgt.dev_class_mdr = src.dev_class_mdr,
                            tgt.dev_class_ivdr = src.dev_class_ivdr,
                            tgt.dev_type = src.dev_type,
                            tgt.udi_di_basic = src.udi_di_basic,
                            tgt.nomenclature_code = src.nomenclature_code,
                            tgt.model_num = src.model_num,
                            tgt.serial_num = src.serial_num,
                            tgt.lot_batch_num = src.lot_batch_num,
                            tgt.dev_mfr_date = src.dev_mfr_date,
                            tgt.dev_returned_to_mfr = src.dev_returned_to_mfr,
                            tgt.implant_facility_name = src.implant_facility_name,
                            tgt.implanted_date_from = src.implanted_date_from,
                            tgt.br_implant_surgeon = src.br_implant_surgeon,
                            tgt.dev_implant_reason = src.dev_implant_reason,
                            tgt.explant_facility_name = src.explant_facility_name,
                            tgt.explanted_date_from = src.explanted_date_from,
                            tgt.br_explant_surgeon = src.br_explant_surgeon,
                            tgt.explant_indication = src.explant_indication,
                            tgt.implant_leftright = src.implant_leftright,
                            tgt.implant_filler = src.implant_filler,
                            tgt.implant_profile = src.implant_profile,
                            tgt.implant_volume = src.implant_volume,
                            tgt.incision_site = src.incision_site,
                            tgt.muscle_placement = src.muscle_placement,
                            tgt.certifying_auth = src.certifying_auth,
                            tgt.certifying_auth_num = src.certifying_auth_num,
                            tgt.num_patients_involved = src.num_patients_involved,
                            tgt.dev_event_desc = src.dev_event_desc,
                            tgt.prelim_analysis = src.prelim_analysis,
                            tgt.root_causes = src.root_causes,
                            tgt.corrective_action = src.corrective_action,
                            tgt.final_comments_narrative = src.final_comments_narrative,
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
                            tgt.udi_di,
                            tgt.dev_class_mdd,
                            tgt.dev_class_ivdd,
                            tgt.dev_class_mdr,
                            tgt.dev_class_ivdr,
                            tgt.dev_type,
                            tgt.udi_di_basic,
                            tgt.nomenclature_code,
                            tgt.model_num,
                            tgt.serial_num,
                            tgt.lot_batch_num,
                            tgt.dev_mfr_date,
                            tgt.dev_returned_to_mfr,
                            tgt.implant_facility_name,
                            tgt.implanted_date_from,
                            tgt.br_implant_surgeon,
                            tgt.dev_implant_reason,
                            tgt.explant_facility_name,
                            tgt.explanted_date_from,
                            tgt.br_explant_surgeon,
                            tgt.explant_indication,
                            tgt.implant_leftright,
                            tgt.implant_filler,
                            tgt.implant_profile,
                            tgt.implant_volume,
                            tgt.incision_site,
                            tgt.muscle_placement,
                            tgt.certifying_auth,
                            tgt.certifying_auth_num,
                            tgt.num_patients_involved,
                            tgt.dev_event_desc,
                            tgt.prelim_analysis,
                            tgt.root_causes,
                            tgt.corrective_action,
                            tgt.final_comments_narrative,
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
                              src.udi_di,
                              src.dev_class_mdd,
                              src.dev_class_ivdd,
                              src.dev_class_mdr,
                              src.dev_class_ivdr,
                              src.dev_type,
                              src.udi_di_basic,
                              src.nomenclature_code,
                              src.model_num,
                              src.serial_num,
                              src.lot_batch_num,
                              src.dev_mfr_date,
                              src.dev_returned_to_mfr,
                              src.implant_facility_name,
                              src.implanted_date_from,
                              src.br_implant_surgeon,
                              src.dev_implant_reason,
                              src.explant_facility_name,
                              src.explanted_date_from,
                              src.br_explant_surgeon,
                              src.explant_indication,
                              src.implant_leftright,
                              src.implant_filler,
                              src.implant_profile,
                              src.implant_volume,
                              src.incision_site,
                              src.muscle_placement,
                              src.certifying_auth,
                              src.certifying_auth_num,
                              src.num_patients_involved,
                              src.dev_event_desc,
                              src.prelim_analysis,
                              src.root_causes,
                              src.corrective_action,
                              src.final_comments_narrative,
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
--        BEGIN
--            UPDATE halo.dimension_configuration
--            SET
--                value = v_current_run
--            WHERE
--                parameter = 'CASE_LINE_LAST_RUN'
--                AND ENTITY_ID = enty_data.ENTITY_ID;
--            COMMIT;
--        EXCEPTION
--            WHEN OTHERS THEN
--                ROLLBACK;
--                proc_mart_error_log('ERROR WHILE UPDATING CURRENT DATE IN TABLE dimension_configuration '
--                                                                || ' '
--                                                                || sqlerrm
--                                                                || ' '
--                                                                || sqlcode
--                                                                || ' '
--                                                                || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);
--
--        END;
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
   AUTHOR:     Ritu

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/08/08  Ritu     1. Created this Procedure
******************************************************************************/
        v_db_object varchar2(4000) := 'PKG_MART_CASE_PER_LINE_IMPORT.PROC_MART_ACTIVITY_LOG';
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
   AUTHOR:     Ritu

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/08/08  Ritu    1. Created this Procedure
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

end pkg_mart_case_per_line_import_old_v1;
/

