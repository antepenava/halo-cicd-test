-- liquibase formatted sql
-- changeset HALO:1764324868533 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_revision_per_line_import.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_revision_per_line_import.sql:null:831be0c04efdce169571a29ee6b227dea0cdb208:create

create or replace package body halo.pkg_mart_revision_per_line_import as
/******************************************************************************
    NAME:       PKG_MART_REVISION_PER_LINE_IMPORT
    PURPOSE:    ETL package for data refresh in Product table ICSR_REVISION_PER_LINE
    AUTHOR:     Utkarsh
    Ver         Date        Author      Description
    ---------   ----------  ---------   ------------------------------------
    5.0         2025/10/14  AA          HLP-15378: Add case statement (as per spec)
    4.0         2025/07/16  Amit Kr.    HLP-13744: Performance Improvement: Removed logging procedures proc_mart_activity_log & proc_mart_error_log
                                            Used PKG_DIM_AGG_REP_LOG package for activity log and error log
    3.0     	2025/07/15  UKS         HLP-13744: Performance Improvement: Added p_entity_id and p_fetch_size in proc_incr_load procedure
                                            Used TEMP_ICSR_XXXXXXX_AGG_REP_LOAD tables with pre-aggregated data
    2.0         2025/01/13  HB          HLP-10961: Updated the logic for case_intake_id column pass master_id insted of linked_master_id
    1.0         2024/07/16  UKS         Created this Procedure
******************************************************************************/

    procedure proc_incr_load (
        p_entity_id  in number,
        p_fetch_size in number default 1
    ) is

        v_db_object     varchar2(4000) := 'PKG_MART_REVISION_PER_LINE_IMPORT.PROC_INCR_LOAD';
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
            dref.master_id,
            dref.revision,
            dref.entity_id
        from
            halo.dimension_refresh dref
        where
                dref.master_coreprocess = 1
            and dref.entity_id = p_entity_id;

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
                    merge into halo.icsr_revision_per_line tgt
                    using (
                        select
                            gpm.master_id                                                   as incident_master_id,
                            (
                                select
                                    gpm1.master_title
                                from
                                    halo.gom_process_master gpm1
                                where
                                        nvl(gpm1.master_deactivated, 0) = 0
                                    and gpm1.current_revision = 1
                                    and gpm1.master_id = gpm.master_orgentity_id
                            )                                                               as master_orgentity_id,
                            rec_lvl.case_intake_id,
                            gpm.revision                                                    as record_revision,
                            (
                                select
                                    gwf1.wf_name
                                from
                                    halo.gom_wf gwf1
                                where
                                    gwf1.wf_id = gpm.master_wf_id
                            )                                                               as workflow,
                            decode(gpm.master_workflow_complete, 1, 'YES', 'NO')            as revision_complete,
                            decode(gpm.master_approved_revision, 1, 'Y', 'N')               as latest_completed_revision,
                            decode(gpm.current_revision, 1, 'YES', 'NO')                    as latest_revision,
                            case
                                when rec_lvl.wf_task_instance_completed = 0 then
                                    rec_lvl.wf_task_name
                                else
                                    'COMPLETED'
                            end                                                             as current_workflow_state,
                            (
                                select
                                    gu.usergroup_name
                                from
                                    halo.gom_wf_tasks   gwt,
                                    halo.gom_usergroups gu
                                where
                                        gwt.wf_task_assignment_1 = gu.usergroup_id
                                    and gwt.wf_task_id = rec_lvl.wf_task_instance_taskid
                            )                                                               as assigned_group,
                            gpm.master_user_id                                              as assigned_user,
                            to_char(rec_lvl.wf_task_instance_dueby, 'DD-MON-YYYY')          as incident_wf_task_due_date,
                            to_char(gpm.last_modified_date, 'DD-MON-YYYY hh24:MI:SS')       as incident_last_modified_date,  --updated
                            decode(gpm.master_deactivated, 1, 'YES', 'NO')                  as record_revision_deactivated,
                            (
                                select
                                    lk.lv_charval1
                                from
                                    halo.gom_lv lk
                                where
                                        lk.lv_refid = 504
                                    and lk.lv_numval1 = gec.c_1_11_1
                            )                                                               as incident_sender_nullification,
                            gec.c_1_11_2                                                    as incident_sender_nullification_reason,
                            gpm.master_priority                                             as incident_priority,
                            gec.c_1_1                                                       as sender_unique_case_id,
                            decode(gec.invalid_case, null, 'NO', 'YES')                     as case_nonvalid,
                            gpm.source_system_ref                                           as company_number,
                            gec.c_1_8_1                                                     as sender_wwucid,
                            (
                                select
                                    glv1.lv_charval1
                                from
                                    halo.gom_lv glv1
                                where
                                        glv1.lv_refid = 500
                                    and glv1.lv_numval1 = gec.c_1_3
                            )                                                               as case_type,   --change as per v3.0
                            (
                                select
                                    glv1.lv_charval1
                                from
                                    halo.gom_lv glv1
                                where
                                        glv1.lv_refid = 10
                                    and glv1.lv_numval1 = gpm.master_type
                            )                                                               as report_type, --change as per v3.0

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
                            end                                                             as incident_latest_receipt_date,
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
                                            when length(gec.c_1_5) = 4  then
                                                to_char(to_date(gec.c_1_5, 'YYYY'), 'YYYY')
                                        end
                                else
                                    null
                            end                                                             as incident_initial_receipt_date,
                            to_char(gpm.master_createtime, 'DD-MON-YYYY hh24:MI:SS')        as record_createtime, --updated
                            gpm.master_created_by                                           as created_by_user,
                            rec_lvl.wf_task_instance_login_user_id                          as last_task_completed_user,
                            case
                                when gpm.master_wf_id != 901 then
                                    to_char(gec.c_1_2, 'DD-MON-YYYY HH24:MI:SS')
                                else
                                    rec_lvl.affiliate_incident_creation_date_d
                            end                                                             as affiliate_latest_receipt_date,  --HLP-15378
                            gec.c_1_7                                                       as incident_expedited_report,
                            (
                                select
                                    glv.lv_charval1
                                from
                                    halo.gom_lv glv
                                where
                                        glv.lv_refid = 506
                                    and glv.lv_numval1 = gec.c_5_4
                            )                                                               as study_type, --change as per v3.0
                            gec.c_5_3                                                       as study_number,
                            rec_lvl.incident_study_reg_number_d                             as study_registration_number,
                            gec.study_arm                                                   as study_arm,
                            tspl.incident_seriousness                                       as case_ser_calculated,
                            tspl.incident_seriousness_fatal_life_threatening_d              as event_fatal_or_lt,
                            tspl.incident_seriousness_d1                                    as incident_event_seriousness,
                            decode(
                                nvl((
                                    select
                                        max(
                                            case
                                                when gegk9i_i.g_k_9_i_2_r_listedness = '3' then
                                                    0
                                                when gegk9i_i.g_k_9_i_2_r_listedness = '2' then
                                                    2
                                                when gegk9i_i.g_k_9_i_2_r_listedness = '1' then
                                                    1
                                            end
                                        )
                                    from
                                        halo.gom_e2br3_g_k_9_i gegk9i_i
                                    where
                                            gegk9i_i.master_id = gpm.master_id
                                        and gegk9i_i.revision = gpm.revision
                                ),
                                    0),
                                2,
                                'UNLISTED',
                                1,
                                'LISTED',
                                'UNKNOWN'
                            )                                                               as case_listedness,
                            decode(
                                nvl((
                                    select
                                        min(lv.lv_numval2) -- Related/unrelated flag (1 = related, 2 = unrelated). Min added just for safety if the code list has duplicates.
                                    from
                                             halo.gom_e2br3_g_k_9_i gegk9i_i
                                        join halo.gom_lv lv on lv.lv_charval2 = gegk9i_i.g_k_9_i_2_r_3
                                                               and lv.lv_refid = 524 -- Note: This code list field uses the text-value - not internal IDs
                                    where
                                            gegk9i_i.master_id = gpm.master_id
                                        and gegk9i_i.revision = gpm.revision
                                ),
                                    0),
                                1,
                                'RELATED',
                                'UNRELATED'
                            )                                                               as case_causality,
                            tspl.incident_event_medical_confirmation_d                      as hcp_confirmed_event,
                            tspl.incident_event_country_occurred                            as event_country,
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
                            )                                                               as reporter_country_primary,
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
                            )                                                               as reporter_qualification_primary,
                            decode(gec.hcpreported, 0, 'NO', 1, 'YES',
                                   2, 'NA', 3, 'UNKNOWN', null)                             as reporter_hcp_reported_primary,
                            ge2b3d.d_2_2a                                                   as patient_age,
                            (
                                select
                                    lk.lv_charval2
                                from
                                    halo.gom_lv lk
                                where
                                        lk.lv_refid = 516
                                    and to_char(lk.lv_charval1) = ge2b3d.d_2_2b
                            )                                                               as patient_age_unit,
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
                            )                                                               as patient_gender,
                            ge2b3d.d_1_1_4                                                  as patient_investigation_number,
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
                            end                                                             as patient_dob,
                            (
                                select
                                    lv_charval1
                                from
                                    halo.gom_lv lk
                                where
                                        lk.lv_refid = 510
                                    and lk.lv_numval1 = ge2b3d.d_2_3
                            )                                                               as patient_age_group,
                            decode(ge2b3d.is_pregnant, 1, 'Yes', 'No')                      as pregnant,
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
                                                to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                            when length(ge2b3d.d_9_1) = 6  then
                                                to_char(to_date(ge2b3d.d_9_1, 'YYYYMM'), 'MON-YYYY')
                                            when length(ge2b3d.d_9_1) = 4  then
                                                to_char(to_date(ge2b3d.d_9_1, 'YYYY'), 'YYYY')
                                        end
                                else
                                    null
                            end                                                             as patient_death_date,
                            (
                                select
                                    lv_charval2
                                from
                                    halo.gom_lv lk
                                where
                                    lk.lv_refid in ( 502, 501 )
                                    and lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
                            )                                                               as patient_autopsy_done,
                            rec_lvl.incident_patient_death_cause_reported_meddra_code_llt   as patient_cause_death_reported_meddra_code_llt
                            ,
                            rec_lvl.incident_patient_death_cause_determined_meddra_code_llt as patient_cause_death_autopsy_meddra_code_llt
                            ,
                            ge2b3d.d_7_2                                                    as patient_medical_history_text,
                            rec_lvl.incident_patient_medical_history_meddra_code            as patient_medical_history_meddra_code_llt
                            ,
                            rec_lvl.incident_patient_drug_history_reported_drug             as patient_product_name_verbatim,
                            (
                                select
                                    gegk_i.g_k_2_2
                                from
                                    halo.gom_e2br3_g_k gegk_i
                                where
                                        gegk_i.master_id = gpm.master_id
                                    and gegk_i.revision = gpm.revision
                                    and gegk_i.g_k_1 = 1
                                    and gegk_i.sort_order = 1
                            )                                                               as product_name_verbatim_primary_suspect,
                            (
                                select
                                    drug_name_override
                                from
                                    halo.gom_e2br3_g_k gegk_i
                                where
                                        gegk_i.master_id = gpm.master_id
                                    and gegk_i.revision = gpm.revision
                                    and gegk_i.g_k_1 = 1
                                    and sort_order = 1
                            )                                                               as incident_drug_coded_title_d,
                            tgkr.incident_drug_substance_name                               as product_substance_name_primary_suspect
                            ,
                            tgkr.incident_drug_substance_strength_value_d                   as product_substance_strength_primary_suspect
                            , --changed
                            (
                                select
                                    lk.lv_charval1
                                from
                                    halo.gom_lv lk
                                where
                                        lk.lv_numval1 = ge23gk.product_type
                                    and lk.lv_refid = 610
                            )                                                               as product_type,
                            decode(
                                upper(ge23gk.g_k_2_5),
                                'FALSE',
                                'NO',
                                'TRUE',
                                'YES'
                            )                                                               as product_blinded_primary_suspect,
                            ge23gk.g_k_3_1                                                  as product_authorisation_number,
                            (
                                select
                                    lk.lv_charval1
                                from
                                    halo.gom_lv lk
                                where
                                        ge23gk.g_k_3_2 = lk.lv_charval2
                                    and lk.lv_refid = 1
                            )                                                               as product_authorisation_country,
                            ge23gk.g_k_3_3                                                  as product_authorisation_holder,
                            (
                                select
                                    listagg(pharm_form_name, '; ' on overflow truncate '...' without count) within group(
                                    order by
                                        mspr.mpd_st_pharm_form_id
                                    )
                                from
                                    halo.gom_e2br3_g_k_4_r gegk4r,
                                    halo.mpd_st_pharm_form mspr
                                where
                                        gegk4r.master_id = gpm.master_id
                                    and gegk4r.revision = gpm.revision
                                    and gegk4r.product_id = ge23gk.id
                                    and gegk4r.g_k_4_r_9_1_codelist = mspr.mpd_st_pharm_form_id
                            )                                                               as product_form_code_primary_suspect, --check again

                            tgkr.aggr_g_k_4_r_9_1                                           as product_form_text_primary_suspect,
                            tgkr.aggr_g_k_4_r_9_2b                                          as product_dose_form_termid_primary_suspect
                            ,
                            tgkr.drug_dosage_roa_code_id                                    as product_route_code_primary_suspect,
                            tgkr.aggr_g_k_4_r_10_1                                          as product_route_text_primary_suspect,
                            tgkr.aggr_incident_drug_dose_d                                  as product_dosage_product_dosage_unit_primary_suspect
                            ,
                            tgkr.aggr_incident_drug_dose_interval_d                         as product_dose_interval_primary_suspect,
                            tgkr.aggr_incident_drug_batch_num                               as product_batch_number_primary_suspect,
                            tgkr.aggr_incident_drug_dosage_admin_start_end_date_d           as product_start_date_product_last_date_primary_suspect
                            ,
                            tgkr.aggr_incident_drug_administration_duration_d               as product_administration_duration_primary_suspect
                            ,
                            tgkr.aggr_incident_drug_dose_description                        as product_dosage_text_primary_suspect,
                            ge23gk.g_k_5a
                            || ' '
                            || ge23gk.g_k_5b                                                as product_dose_to_event,
                            (
                                select
                                    lk.lv_charval1
                                from
                                    halo.gom_lv lk
                                where
                                        lk.lv_refid = 515
                                    and lk.lv_numval1 = ge23gk.g_k_8
                            )                                                               as product_action_taken,
                            tgkr.incident_drug_additional_info_code                         as product_additional_info_coded,
                            tgkr.incident_drug_indication                                   as product_indication_verbatim,
                            tgkr.incident_drug_indication_meddra_code                       as product_indication_meddra_code_llt,
                            tgked.incident_drug_reported_name_other_suspect_d               as product_name_verbatim_other_suspect,
                            tgked.incident_drug_coded_title_other_suspect_d,
                            tspl.incident_event_as_reported_d                               as event_as_reported,
                            tspl.incident_event_meddra_soc_d                                as event_meddra_soc,
                            tspl.incident_event_meddra_pt_d                                 as event_meddra_pt,
                            tspl.incident_event_meddra_llt_d                                as event_meddra_llt,
                            tspl.fatal_lt_events_llt_d                                      as f_lt_event_llt,
                            tspl.incident_seriousness_d1                                    as non_f_lt,
                            tspl.event_seriousness_d1                                       as event_seriousness,
                            nvl(tspl.incident_event_outcome_d, '')                          as event_outcome,
                            tspl.incident_event_start_date_d                                as earliest_event_onset_date,
                            (
                                case
                                    when tspl.total_outcome = tspl.total_event then
                                        tspl.max_e_i_5
                                    else
                                        'Ongoing'
                                end
                            )                                                               as latest_event_onset_date,
                            tspl.incident_event_intensity                                   as event_intensity,
                            geh.h_1                                                         as case_narrative,
                            geh.h_4                                                         as sender_comment,
                            kwrds.keyword                                                   as keyword,
                            rec_lvl.incident_case_identifier_d                              as sender_case_id,
                            rec_lvl.incident_linked_report                                  as case_linked_report,
                            to_char(gpm.last_modified_date, 'DD-MON-YYYY hh24:MI:SS')       as last_modify_dt, --updated
                            gpm.master_wf_id                                                as wf_id,
                            gpm.entity_id                                                   as entity_id
                        from
                                 halo.gom_process_master gpm
                            join halo.temp_icsr_rec_lvl_agg_rep_load    rec_lvl on gpm.master_id = rec_lvl.master_id
                                                                                and gpm.revision = rec_lvl.revision
                                                                                and gpm.entity_id = rec_lvl.entity_id
                            left join halo.gom_e2br3_c                       gec on gpm.master_id = gec.master_id
                                                              and gpm.revision = gec.revision
                                                              and gpm.entity_id = gec.entity_id
                            left join halo.gom_e2br3_d                       ge2b3d on gpm.master_id = ge2b3d.master_id
                                                                 and gpm.revision = ge2b3d.revision
                                                                 and gpm.entity_id = ge2b3d.entity_id
                            left join halo.gom_e2br3_g_k                     ge23gk on gpm.master_id = ge23gk.master_id
                                                                   and gpm.entity_id = ge23gk.entity_id
                                                                   and gpm.revision = ge23gk.revision
                                                                   and ge23gk.g_k_1 = 1
                                                                   and ge23gk.sort_order = 1
                            left join halo.temp_icsr_prod_g_k_r_agg_rep_load tgkr on gpm.master_id = tgkr.master_id
                                                                                     and gpm.revision = tgkr.revision
                                                                                     and ge23gk.id = tgkr.product_id
                                                                                     and gpm.entity_id = tgkr.entity_id
                            left join gom_e2br3_h                            geh on gpm.master_id = geh.master_id
                                                         and gpm.revision = geh.revision
                                                         and gpm.entity_id = geh.entity_id
                            left join halo.temp_icsr_keyword_agg_rep_load    kwrds on gpm.master_id = kwrds.master_id
                                                                                   and gpm.entity_id = kwrds.entity_id
                            left join halo.temp_icsr_case_evnt_agg_rep_load  tspl on gpm.master_id = tspl.master_id
                                                                                    and gpm.revision = tspl.revision
                                                                                    and gpm.entity_id = tspl.entity_id
                            left join halo.temp_icsr_case_prod_agg_rep_load  tgked on gpm.master_id = tgked.master_id
                                                                                     and gpm.revision = tgked.revision
                                                                                     and gpm.entity_id = tgked.entity_id
                        where
                                gpm.master_coreprocess = 1
                            and gpm.master_id = v_master_list(indx).master_id
                            and gpm.revision = v_master_list(indx).revision
                            and gpm.entity_id = p_entity_id
                    ) src on ( src.incident_master_id = tgt.incident_master_id
                               and src.record_revision = tgt.record_revision
                               and src.entity_id = tgt.entity_id )
                    when matched then update
                    set tgt.master_orgentity_id = src.master_orgentity_id,
                        tgt.case_intake_id = src.case_intake_id,
                        tgt.workflow = src.workflow,
                        tgt.revision_complete = src.revision_complete,
                        tgt.latest_completed_revision = src.latest_completed_revision,
                        tgt.latest_revision = src.latest_revision,
                        tgt.current_workflow_state = src.current_workflow_state,
                        tgt.assigned_group = src.assigned_group,
                        tgt.assigned_user = src.assigned_user,
                        tgt.incident_wf_task_due_date = src.incident_wf_task_due_date,
                        tgt.incident_last_modified_date = src.incident_last_modified_date,
                        tgt.record_revision_deactivated = src.record_revision_deactivated,
                        tgt.incident_sender_nullification = src.incident_sender_nullification,
                        tgt.incident_sender_nullification_reason = src.incident_sender_nullification_reason,
                        tgt.incident_priority = src.incident_priority,
                        tgt.sender_unique_case_id = src.sender_unique_case_id,
                        tgt.case_nonvalid = src.case_nonvalid,
                        tgt.company_number = src.company_number,
                        tgt.sender_wwucid = src.sender_wwucid,
                        tgt.case_type = src.case_type,
                        tgt.report_type = src.report_type,
                        tgt.incident_latest_receipt_date = src.incident_latest_receipt_date,
                        tgt.incident_initial_receipt_date = src.incident_initial_receipt_date,
                        tgt.record_createtime = src.record_createtime,
                        tgt.created_by_user = src.created_by_user,
                        tgt.last_task_completed_user = src.last_task_completed_user,
                        tgt.affiliate_latest_receipt_date = src.affiliate_latest_receipt_date,
                        tgt.incident_expedited_report = src.incident_expedited_report,
                        tgt.study_type = src.study_type,
                        tgt.study_number = src.study_number,
                        tgt.study_registration_number = src.study_registration_number,
                        tgt.study_arm = src.study_arm,
                        tgt.case_ser_calculated = src.case_ser_calculated,
                        tgt.event_fatal_or_lt = src.event_fatal_or_lt,
                        tgt.incident_event_seriousness = src.incident_event_seriousness,
                        tgt.case_listedness = src.case_listedness,
                        tgt.case_causality = src.case_causality,
                        tgt.hcp_confirmed_event = src.hcp_confirmed_event,
                        tgt.event_country = src.event_country,
                        tgt.reporter_country_primary = src.reporter_country_primary,
                        tgt.reporter_qualification_primary = src.reporter_qualification_primary,
                        tgt.reporter_hcp_reported_primary = src.reporter_hcp_reported_primary,
                        tgt.patient_age = src.patient_age,
                        tgt.patient_age_unit = src.patient_age_unit,
                        tgt.patient_gender = src.patient_gender,
                        tgt.patient_investigation_number = src.patient_investigation_number,
                        tgt.patient_dob = src.patient_dob,
                        tgt.patient_age_group = src.patient_age_group,
                        tgt.pregnant = src.pregnant,
                        tgt.patient_death_date = src.patient_death_date,
                        tgt.patient_autopsy_done = src.patient_autopsy_done,
                        tgt.patient_cause_death_reported_meddra_code_llt = src.patient_cause_death_reported_meddra_code_llt,
                        tgt.patient_cause_death_autopsy_meddra_code_llt = src.patient_cause_death_autopsy_meddra_code_llt,
                        tgt.patient_medical_history_text = src.patient_medical_history_text,
                        tgt.patient_medical_history_meddra_code_llt = src.patient_medical_history_meddra_code_llt,
                        tgt.patient_product_name_verbatim = src.patient_product_name_verbatim,
                        tgt.product_name_verbatim_primary_suspect = src.product_name_verbatim_primary_suspect,
                        tgt.incident_drug_coded_title_d = src.incident_drug_coded_title_d,
                        tgt.product_substance_name_primary_suspect = src.product_substance_name_primary_suspect,
                        tgt.product_substance_strength_primary_suspect = src.product_substance_strength_primary_suspect,
                        tgt.product_type = src.product_type,
                        tgt.product_blinded_primary_suspect = src.product_blinded_primary_suspect,
                        tgt.product_authorisation_number = src.product_authorisation_number,
                        tgt.product_authorisation_country = src.product_authorisation_country,
                        tgt.product_authorisation_holder = src.product_authorisation_holder,
                        tgt.product_form_code_primary_suspect = src.product_form_code_primary_suspect,
                        tgt.product_form_text_primary_suspect = src.product_form_text_primary_suspect,
                        tgt.product_dose_form_termid_primary_suspect = src.product_dose_form_termid_primary_suspect,
                        tgt.product_route_code_primary_suspect = src.product_route_code_primary_suspect,
                        tgt.product_route_text_primary_suspect = src.product_route_text_primary_suspect,
                        tgt.product_dosage_product_dosage_unit_primary_suspect = src.product_dosage_product_dosage_unit_primary_suspect
                        ,
                        tgt.product_dose_interval_primary_suspect = src.product_dose_interval_primary_suspect,
                        tgt.product_batch_number_primary_suspect = src.product_batch_number_primary_suspect,
                        tgt.product_start_date_product_last_date_primary_suspect = src.product_start_date_product_last_date_primary_suspect
                        ,
                        tgt.product_administration_duration_primary_suspect = src.product_administration_duration_primary_suspect,
                        tgt.product_dosage_text_primary_suspect = src.product_dosage_text_primary_suspect,
                        tgt.product_dose_to_event = src.product_dose_to_event,
                        tgt.product_action_taken = src.product_action_taken,
                        tgt.product_additional_info_coded = src.product_additional_info_coded,
                        tgt.product_indication_verbatim = src.product_indication_verbatim,
                        tgt.product_indication_meddra_code_llt = src.product_indication_meddra_code_llt,
                        tgt.product_name_verbatim_other_suspect = src.product_name_verbatim_other_suspect,
                        tgt.incident_drug_coded_title_other_suspect_d = src.incident_drug_coded_title_other_suspect_d,
                        tgt.event_as_reported = src.event_as_reported,
                        tgt.event_meddra_soc = src.event_meddra_soc,
                        tgt.event_meddra_pt = src.event_meddra_pt,
                        tgt.event_meddra_llt = src.event_meddra_llt,
                        tgt.f_lt_event_llt = src.f_lt_event_llt,
                        tgt.non_f_lt = src.non_f_lt,
                        tgt.event_seriousness = src.event_seriousness,
                        tgt.event_outcome = src.event_outcome,
                        tgt.earliest_event_onset_date = src.earliest_event_onset_date,
                        tgt.latest_event_onset_date = src.latest_event_onset_date,
                        tgt.event_intensity = src.event_intensity,
                        tgt.case_narrative = src.case_narrative,
                        tgt.sender_comment = src.sender_comment,
                        tgt.keyword = src.keyword,
                        tgt.sender_case_id = src.sender_case_id,
                        tgt.case_linked_report = src.case_linked_report,
                        tgt.last_modify_dt = src.last_modify_dt,
                        tgt.wf_id = src.wf_id
                    when not matched then
                    insert (
                        tgt.incident_master_id,
                        tgt.master_orgentity_id,
                        tgt.case_intake_id,
                        tgt.record_revision,
                        tgt.workflow,
                        tgt.revision_complete,
                        tgt.latest_completed_revision,
                        tgt.latest_revision,
                        tgt.current_workflow_state,
                        tgt.assigned_group,
                        tgt.assigned_user,
                        tgt.incident_wf_task_due_date,
                        tgt.incident_last_modified_date,
                        tgt.record_revision_deactivated,
                        tgt.incident_sender_nullification,
                        tgt.incident_sender_nullification_reason,
                        tgt.incident_priority,
                        tgt.sender_unique_case_id,
                        tgt.case_nonvalid,
                        tgt.company_number,
                        tgt.sender_wwucid,
                        tgt.case_type,
                        tgt.report_type,
                        tgt.incident_latest_receipt_date,
                        tgt.incident_initial_receipt_date,
                        tgt.record_createtime,
                        tgt.created_by_user,
                        tgt.last_task_completed_user,
                        tgt.affiliate_latest_receipt_date,
                        tgt.incident_expedited_report,
                        tgt.study_type,
                        tgt.study_number,
                        tgt.study_registration_number,
                        tgt.study_arm,
                        tgt.case_ser_calculated,
                        tgt.event_fatal_or_lt,
                        tgt.incident_event_seriousness,
                        tgt.case_listedness,
                        tgt.case_causality,
                        tgt.hcp_confirmed_event,
                        tgt.event_country,
                        tgt.reporter_country_primary,
                        tgt.reporter_qualification_primary,
                        tgt.reporter_hcp_reported_primary,
                        tgt.patient_age,
                        tgt.patient_age_unit,
                        tgt.patient_gender,
                        tgt.patient_investigation_number,
                        tgt.patient_dob,
                        tgt.patient_age_group,
                        tgt.pregnant,
                        tgt.patient_death_date,
                        tgt.patient_autopsy_done,
                        tgt.patient_cause_death_reported_meddra_code_llt,
                        tgt.patient_cause_death_autopsy_meddra_code_llt,
                        tgt.patient_medical_history_text,
                        tgt.patient_medical_history_meddra_code_llt,
                        tgt.patient_product_name_verbatim,
                        tgt.product_name_verbatim_primary_suspect,
                        tgt.incident_drug_coded_title_d,
                        tgt.product_substance_name_primary_suspect,
                        tgt.product_substance_strength_primary_suspect,
                        tgt.product_type,
                        tgt.product_blinded_primary_suspect,
                        tgt.product_authorisation_number,
                        tgt.product_authorisation_country,
                        tgt.product_authorisation_holder,
                        tgt.product_form_code_primary_suspect,
                        tgt.product_form_text_primary_suspect,
                        tgt.product_dose_form_termid_primary_suspect,
                        tgt.product_route_code_primary_suspect,
                        tgt.product_route_text_primary_suspect,
                        tgt.product_dosage_product_dosage_unit_primary_suspect,
                        tgt.product_dose_interval_primary_suspect,
                        tgt.product_batch_number_primary_suspect,
                        tgt.product_start_date_product_last_date_primary_suspect,
                        tgt.product_administration_duration_primary_suspect,
                        tgt.product_dosage_text_primary_suspect,
                        tgt.product_dose_to_event,
                        tgt.product_action_taken,
                        tgt.product_additional_info_coded,
                        tgt.product_indication_verbatim,
                        tgt.product_indication_meddra_code_llt,
                        tgt.product_name_verbatim_other_suspect,
                        tgt.incident_drug_coded_title_other_suspect_d,
                        tgt.event_as_reported,
                        tgt.event_meddra_soc,
                        tgt.event_meddra_pt,
                        tgt.event_meddra_llt,
                        tgt.f_lt_event_llt,
                        tgt.non_f_lt,
                        tgt.event_seriousness,
                        tgt.event_outcome,
                        tgt.earliest_event_onset_date,
                        tgt.latest_event_onset_date,
                        tgt.event_intensity,
                        tgt.case_narrative,
                        tgt.sender_comment,
                        tgt.keyword,
                        tgt.sender_case_id,
                        tgt.case_linked_report,
                        tgt.last_modify_dt,
                        tgt.wf_id,
                        tgt.entity_id )
                    values
                        ( src.incident_master_id,
                          src.master_orgentity_id,
                          src.case_intake_id,
                          src.record_revision,
                          src.workflow,
                          src.revision_complete,
                          src.latest_completed_revision,
                          src.latest_revision,
                          src.current_workflow_state,
                          src.assigned_group,
                          src.assigned_user,
                          src.incident_wf_task_due_date,
                          src.incident_last_modified_date,
                          src.record_revision_deactivated,
                          src.incident_sender_nullification,
                          src.incident_sender_nullification_reason,
                          src.incident_priority,
                          src.sender_unique_case_id,
                          src.case_nonvalid,
                          src.company_number,
                          src.sender_wwucid,
                          src.case_type,
                          src.report_type,
                          src.incident_latest_receipt_date,
                          src.incident_initial_receipt_date,
                          src.record_createtime,
                          src.created_by_user,
                          src.last_task_completed_user,
                          src.affiliate_latest_receipt_date,
                          src.incident_expedited_report,
                          src.study_type,
                          src.study_number,
                          src.study_registration_number,
                          src.study_arm,
                          src.case_ser_calculated,
                          src.event_fatal_or_lt,
                          src.incident_event_seriousness,
                          src.case_listedness,
                          src.case_causality,
                          src.hcp_confirmed_event,
                          src.event_country,
                          src.reporter_country_primary,
                          src.reporter_qualification_primary,
                          src.reporter_hcp_reported_primary,
                          src.patient_age,
                          src.patient_age_unit,
                          src.patient_gender,
                          src.patient_investigation_number,
                          src.patient_dob,
                          src.patient_age_group,
                          src.pregnant,
                          src.patient_death_date,
                          src.patient_autopsy_done,
                          src.patient_cause_death_reported_meddra_code_llt,
                          src.patient_cause_death_autopsy_meddra_code_llt,
                          src.patient_medical_history_text,
                          src.patient_medical_history_meddra_code_llt,
                          src.patient_product_name_verbatim,
                          src.product_name_verbatim_primary_suspect,
                          src.incident_drug_coded_title_d,
                          src.product_substance_name_primary_suspect,
                          src.product_substance_strength_primary_suspect,
                          src.product_type,
                          src.product_blinded_primary_suspect,
                          src.product_authorisation_number,
                          src.product_authorisation_country,
                          src.product_authorisation_holder,
                          src.product_form_code_primary_suspect,
                          src.product_form_text_primary_suspect,
                          src.product_dose_form_termid_primary_suspect,
                          src.product_route_code_primary_suspect,
                          src.product_route_text_primary_suspect,
                          src.product_dosage_product_dosage_unit_primary_suspect,
                          src.product_dose_interval_primary_suspect,
                          src.product_batch_number_primary_suspect,
                          src.product_start_date_product_last_date_primary_suspect,
                          src.product_administration_duration_primary_suspect,
                          src.product_dosage_text_primary_suspect,
                          src.product_dose_to_event,
                          src.product_action_taken,
                          src.product_additional_info_coded,
                          src.product_indication_verbatim,
                          src.product_indication_meddra_code_llt,
                          src.product_name_verbatim_other_suspect,
                          src.incident_drug_coded_title_other_suspect_d,
                          src.event_as_reported,
                          src.event_meddra_soc,
                          src.event_meddra_pt,
                          src.event_meddra_llt,
                          src.f_lt_event_llt,
                          src.non_f_lt,
                          src.event_seriousness,
                          src.event_outcome,
                          src.earliest_event_onset_date,
                          src.latest_event_onset_date,
                          src.event_intensity,
                          src.case_narrative,
                          src.sender_comment,
                          src.keyword,
                          src.sender_case_id,
                          src.case_linked_report,
                          src.last_modify_dt,
                          src.wf_id,
                          src.entity_id );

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
                                                   || dbms_utility.format_error_backtrace, v_db_object, null);
    end;

end pkg_mart_revision_per_line_import;
/

