-- liquibase formatted sql
-- changeset HALO:1764324985305 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\proc_icsr_rep_prod_event_incr.sql
-- sqlcl_snapshot src/database/halo/procedures/proc_icsr_rep_prod_event_incr.sql:null:b5b6fe0f26d61abe9a2293aa340021edd0e1ac11:create

create or replace procedure halo.proc_icsr_rep_prod_event_incr is ------------------------------------------------  
-- Purpose:            Supporting function - populates static / materizlied table of ICSR incidents for the signal module. To be replace with mart data in later release.
-- Input/Output:       i_master_id: Id of the filter record
-- Version:            1.0, Raj Kumar, 2024-07-07, Created, HLP-9479 (PSP, 09-07-2024, ported into HALODEV and added header)
--                     2.0, PSP, 2024-07-09, PSP, Updated to use views instead of running directly on the HALODB tables (to support multi-tenancy). Updated to run without initial date being populated first. Updated to use current timestamp instead of systimestamp to use local DB timezone. 
--                     3.0, psp, 2024-07-23, Added completion_date, HLP-9023 
--                     4.0, vo,  2024-07-26, Change the event.hlgt_code to event.hlt_code HLP-8959
--                     5.0, PSP, 2024-07-31, PSP, Added product group HLP-9882
--                     6.0, PSP, 2024-08-14, HLP-10122, Added "nulls last" on the causality block grouping to prevent blank causality rows to take priority 
--                     7.0, UKS, 2024-08-14, Added strength value and unit (HLP-10103)
------------------------------------------------  
    v_db_object     varchar2(4000) := 'PROC_ICSR_REP_PROD_EVENT_INCR';
    type master_list is
        table of report_signal_master_list%rowtype;
    fetch_size      number;
    v_last_run      timestamp;
    v_current_run   timestamp;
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
        gom_process_master
    where
            master_coreprocess = 1
        and last_modified_date >= v_last_run;

begin
    gom_set_session_tz;
 
        -- Run once for each tenant (serial processing - we may consider changing this later)

    for z in (
        select
            entity_id
        from
            gom_halo_all_entity_ids
    ) loop
 
        -- Set context. This ensures that data are pulled for a specific entity
        halo_ctx.set_context(
            p_name  => 'halo_entity_id',
            p_value => z.entity_id
        );
        begin
            select
                min(to_number(value)) -- if entity_id = 1 has a config we take the smallest available
            into fetch_size
            from
                halo.report_signal_config_det
            where
                    upper(parameter) = 'ICSR_DATA_FETCH_LMT'
                and entity_id = 1;

        exception
            when others then
                dbms_output.put_line(sqlerrm
                                     || ' '
                                     || sqlcode
                                     || ' ' || dbms_utility.format_error_backtrace);
--                PKG_MART_REPORT_DATA_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE FETCHING FETCH SIZE FROM REPORT_SIGNAL_CONFIG_DET TABLE '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
                return;
        end;

        begin
            select
                to_timestamp(value, 'DD-MM-YY HH24:MI:SS')
            into v_last_run
            from
                halo.report_signal_config_det
            where
                    parameter = 'ICSR_REV_PL_LAST_RUN'
                and entity_id = z.entity_id;

        exception
            when no_data_found then
                insert into halo.report_signal_config_det (
                    parameter,
                    value
                ) values ( 'ICSR_REV_PL_LAST_RUN',
                           to_char((current_timestamp - interval '10' year), 'DD-MM-YY HH24:MI:SS') ) returning current_timestamp - interval
                           '10' year into v_last_run;

            when others then
                dbms_output.put_line(sqlerrm
                                     || ' '
                                     || sqlcode
                                     || ' ' || dbms_utility.format_error_backtrace);
--                PKG_MART_REPORT_DATA_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE FETCHING LAST RUN DATE FROM REPORT_SIGNAL_CONFIG_DET TABLE '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
                return;
        end;
    --SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
        begin
            select
                current_timestamp
            into v_current_run
            from
                dual;

        exception
            when others then
                dbms_output.put_line(sqlerrm
                                     || ' '
                                     || sqlcode
                                     || ' ' || dbms_utility.format_error_backtrace);
--                PKG_MART_REPORT_DATA_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE FETCHING CURRENT DATE '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
                return;
        end;
    /***********************START OF MERGE************/
--        PKG_MART_REPORT_DATA_IMPORT.PROC_MART_ACTIVITY_LOG('ACTIVITY STATUS : START INCREMENTAL');
        open master_id_list;
        loop
            fetch master_id_list
            bulk collect into v_master_list limit fetch_size;
       -- EXIT WHEN MASTER_ID_LIST%NOTFOUND;
            exit when v_master_list.count = 0;
            begin
                forall indx in v_master_list.first..v_master_list.last save exceptions
                    merge into halo.icsr_rep_prod_event_lst tgt
                    using (
                        select
                            main.master_createtime,
                            main.master_id,
                            main.c_1_1_case_number,
                            main.c_1_3_source,
                            to_date(substr(main.c_1_4_case_receipt_date, 1, 8),
                                    'YYYYMMDD')                                                               case_initial_receipt_date
                                    ,
                            to_date(substr(main.c_1_5_case_receive_date, 1, 8),
                                    'YYYYMMDD')                                                               case_latest_receipt_date
                                    ,
                            main.c_5_4_study_type,
                            decode(e_i_3_2_event_seriousness, null, 'Non-serious', e_i_3_2_event_seriousness) evt_ser_calculated,
                            main.c_5_3_study_id,
                            main.c_5_1_r_1_eudract_no,
                            main.case_ser_calculated,
                            main.e_i_2_1b_event_soc,
                            main.event_soc_code,
                            main.e_i_9_country,
                            main.patient_age,
                            main.d_5_patient_sex,
                            main.d_1_4_patient_subj_number,
                            case
                                when validate_conversion(rpad(
                                    substr(main.d_2_1_patient_dob, 1, 8),
                                    8,
                                    '01'
                                ) as
                                    date,
                        'YYYYMMDD') = 1 then
                                    rpad(
                                        substr(main.d_2_1_patient_dob, 1, 8),
                                        8,
                                        '01'
                                    )
                                else
                                    null
                            end                                                                               d_2_1_patient_dob,
                            main.d_2_3_patient_age_group,
                            (
                                select
                                    lv_numval2
                                from
                                    gom_lv
                                where
                                        lv_refid = 510
                                    and lv_charval1 = main.d_2_3_patient_age_group
                            )                                                                                 years_nummeric,
                            main.product_id,
                            main.g_k_2_5_product,
                            main.g_k_2_5_blinded,
                            main.product_as_reported,
                            main.g_k_2_5_blinding_status,
                            main.g_k_4_r_9_1_drug_form,
                            main.g_k_4_r_product_route,
                            main.g_k_2_4_r_product_dose_and_freq,
                            main.product_strength,
                            main.g_k_8_drug_action_taken,
                            main.g_k_4_r_treatment_dates,
                            main.g_k_4_r_treatment_duration,
                            main.e_i_2_1b_event_pt,
                            main.e_i_1_2_ae_verbatim_reported,
                            main.e_i_3_2_event_seriousness,
                            main.e_i_7_event_outcome,
                            case
                                when validate_conversion(rpad(
                                    substr(main.e_i_4_event_onset_date, 1, 8),
                                    8,
                                    '01'
                                ) as
                                    date,
                        'YYYYMMDD') = 1 then
                                    to_date(rpad(
                                        substr(main.e_i_4_event_onset_date, 1, 8),
                                        8,
                                        '01'
                                    ),
                                            'YYYYMMDD')
                                else
                                    null
                            end                                                                               e_i_4_event_onset_date,
                            case
                                when validate_conversion(rpad(
                                    substr(main.e_i_5_event_stop_date, 1, 8),
                                    8,
                                    '01'
                                ) as
                                    date,
                        'YYYYMMDD') = 1 then
                                    to_date(rpad(
                                        substr(main.e_i_5_event_stop_date, 1, 8),
                                        8,
                                        '01'
                                    ),
                                            'YYYYMMDD')
                                else
                                    null
                            end                                                                               e_i_5_event_stop_date,
                            main.e_i_2_1b_event_llt,
                            main.e_i_intensity,
                            prod_event.g_k_9_i_2_r_listedness                                                 g_k_9_i_event_listedness
                            ,
                            prod_event.g_k_9_i_2_r_3                                                          g_k_9_i_event_causality
                            ,
                            prod_event_reported.g_k_9_i_2_r_3                                                 g_k_9_i_event_causality_reported
                            ,
                            case
                                when prod_event_reported.g_k_9_i_2_r_3_eu = 1
                                     or prod_event.g_k_9_i_2_r_3_eu = 1 then
                                    'Reasonable possibility'
                                else
                                    'No reasonable possibility'
                            end                                                                               g_k_9_i_event_causality_worst_case
                            ,
                            case
                                when e_i_3_2_event_seriousness = 'Serious'
                                     and ( prod_event_reported.g_k_9_i_2_r_3_eu = 1
                                           or prod_event.g_k_9_i_2_r_3_eu = 1 )
                                     and prod_event.g_k_9_i_2_r_listedness = 'Unlisted' then
                                    '*'
                                else
                                    ' '
                            end                                                                               susar,
                            case
                                when prod_event.g_k_9_i_3_1a is null then
                                    '-'
                                when prod_event.g_k_9_i_3_1a < 60    then
                                    prod_event.g_k_9_i_3_1a || ' seconds'
                                when prod_event.g_k_9_i_3_1a < 3600  then
                                    round((prod_event.g_k_9_i_3_1a / 60), 1)
                                    || ' minutes'
                                when prod_event.g_k_9_i_3_1a < 86400 then
                                    round((prod_event.g_k_9_i_3_1a / 3600), 1)
                                    || ' hours'
                                when prod_event.g_k_9_i_3_1a < 86400 then
                                    round((prod_event.g_k_9_i_3_1a / 3600), 1)
                                    || ' hours'
                                else
                                    round((prod_event.g_k_9_i_3_1a / 86400), 1)
                                    || ' days'
                            end                                                                               g_k_9_i_drug_adm_to_event_interval
                            ,
                            dbms_lob.substr(main.h_4_company_comment, 4000)                                   h_4_company_comment,
                            prod_event.g_k_9_i_2_r_3_eu                                                       g_k_9_i_2_r_3_eu_causality
                            ,
                            prod_event_reported.g_k_9_i_2_r_3_eu                                              g_k_9_i_2_r_3_eu_reported_causality
                            ,
                            case
                                when prod_event_reported.g_k_9_i_2_r_3_eu = 1
                                     or prod_event.g_k_9_i_2_r_3_eu = 1 then
                                    1
                                else
                                    2
                            end                                                                               g_k_9_i_2_r_3_eu_worst_causality
                            ,
                            main.e_i_3_2a                                                                     e_i_3_2a_serious_death,
                            main.e_i_3_2b                                                                     e_i_3_2b_serious_lt,
                            main.e_i_3_2c                                                                     e_i_3_2c_serious_hosp,
                            main.e_i_3_2d                                                                     e_i_3_2d_serious_disabling
                            ,
                            main.e_i_3_2e                                                                     e_i_3_2e_serious_congenital_anomaly
                            ,
                            main.e_i_3_2f                                                                     e_i_3_2f_other,
                            main.llt_code                                                                     event_llt_code,
                            main.pt_code                                                                      event_pt_code,
                            main.revision,
                            (
                                select
                                    listagg(llt.llt_name
                                            || ' ('
                                            || llt.pt_code
                                            || ')', '; ' on overflow truncate)
                                from
                                         gom_e2br3_g_k_7_r r
                                    join meddra_low_level_term llt on llt.llt_code = r.g_k_7_r_2b
                                                                      and llt.meddra_version = 27
                                                                      and llt.language_code = 'EN'
                                where
                                        r.master_id = main.master_id
                                    and r.revision = main.revision
                                    and r.product_id = main.prod_id
                            )                                                                                 coded_indication,
                            prod_event.ae_dechallenge                                                         ae_dechallenge,
                            prod_event.ae_rechallenge                                                         ae_rechallenge,
                            substr((
                                select
                                    listagg(distinct r.g_k_4_r_7, '; ' on overflow truncate)
                                from
                                    view_gom_e2br3_g_k_4_r r
                                where
                                        r.master_id = main.master_id
                                    and r.revision = main.revision
                                    and r.product_id = main.prod_id
                            ),
                                   1,
                                   100)                                                                       lot_no,
                            main.hlt_name                                                                     event_hlt_name,
                            main.hlgt_name                                                                    event_hlgt_name,
                            main.event_hlt_code,
                            main.event_hlgt_code,
                            main.narrative,
                            main.pregnant,
                            main.medical_history_pt                                                           medical_history,
                            main.event_duration,
                            main.medically_confirmed,
                            main.event_onset_latency,
                            main.medical_history_hlt                                                          medical_history_hlt,
                            main.medical_history_hlgt                                                         medical_history_hlgt,
                            main.g_k_1_product_role,
                            main.classifications,
                            main.date_of_death,
                            main.death_cause_reported_llt,
                            main.death_cause_determined_llt,
                            main.datasheet_listedness,
                            main.event_id,
                            main.g_k_8_drug_action_taken_r3,
                            main.event_alert_term,
                            main.event_always_serious_term,
                            api.substance_preferred_name,
                            api.substance_group_name                                                          substance_group_name,
                            null                                                                              mpd_substance_id, -- Not used in line list - only in filter
                            null                                                                              substance_group_id, -- Not used in line list - only in filter
                            substr((
                                select
                                    listagg(pg.master_title, ', ' on overflow truncate)
                                from
                                         mpd_pi pi
                                    join mpd_pi_link_mp                    l on pi.mpd_pi_id = l.mpd_pi_id
                                    join mpd_mp                            mp on l.mpd_mp_id = mp.mpd_mp_id
                                    join gom_process_master                mpm on mpm.master_id = mp.master_id
                                                                   and mpm.revision = mp.revision
                                                                   and mpm.current_revision = 1
                                                                   and master_deactivated = 0
                                    join gom_process_master_linked_records x on x.linked_master_id = mp.master_id
                                    join gom_process_master                pg on pg.master_id = x.master_id
                                                                  and pg.revision = x.revision
                                                                  and pg.current_revision = 1
                                                                  and pg.master_deactivated = 0
                                where
                                        pi.mpd_pi_id = main.mpd_pi_id
                                    and(pi.nullified_date is null) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                            ),
                                   1,
                                   2000)                                                                      product_group,
                            main.drug_name_override,
                            main.d_2_2a,
                            main.d_2_2b,
                            main.prod_id,
                            prod_event.g_k_9_i_3_1a                                                           admin_first_dose_to_event_interval_number
                            ,
                            prod_event.g_k_9_i_3_1b                                                           admin_first_dose_to_event_interval_unit
                            ,
                            prod_event.g_k_9_i_3_2a                                                           admin_last_dose_to_event_interval_number
                            ,
                            prod_event.g_k_9_i_3_2b                                                           admin_last_dose_to_event_interval_unit
                            ,
                            e_i_6a                                                                            event_duration_number,
                            e_i_6b                                                                            event_duration_unit,
                            central_receipt_date,
--                                    prod_strength,
                            case_country,
                                    -------------------
                            (
                                select
                                    listagg(distinct ref_type
                                                     || ': '
                                                     || ref_id, ', ' on overflow truncate)
                                from
                                    (
                                        select
                                            gerc191r.c_1_9_1_r_1 ref_type,
                                            gerc191r.c_1_9_1_r_2 ref_id
                                        from
                                            gom_e2br3_c_1_9_1_r gerc191r
                                        where
                                                gerc191r.master_id = main.master_id
                                            and gerc191r.revision = main.revision
                                    )
                            )                                                                                 e2b_references,
                            (
                                select
                                    listagg(x.keyword, ', ' on overflow truncate)
                                from
                                    gom_process_master_x_keywords x
                                where
                                        x.master_id = main.master_id
                                    and x.context = 'TAG'
                            )                                                                                 keywords,
                            (
                                select
                                    trunc(max(wf_task_instance_completedtime)) /* Max used to support unlikely - but possible - scenarios where same revision workflow is completed more than once */
                                from
                                    gom_wf_task_instance gi
                                where
                                        gi.wf_task_processrecordid = main.master_id
                                    and gi.process_record_revision = main.revision
                                    and gi.wf_task_instance_completed = 1
                                    and gi.wf_task_instance_wfcomplete = 1
                            )                                                                                 completion_date
                        from  
                                /* MAIN SELECT */
                            (
                                select
                                    gm.master_id                                             master_id,
                                    gm.master_createtime                                     master_createtime,
                                    c_1_1                                                    c_1_1_case_number,
                                    nvl((
                                        select
                                            c_2_r_3
                                        from
                                            gom_e2br3_c_2_r r
                                        where
                                                r.master_id = gm.master_id
                                            and r.revision = gm.revision
                                            and c_2_r_5 = '1'
                                            and rownum = 1
                                    ),
                                        nvl(event.e_i_9, '-'))                               case_country,
                                    case_ser_calculated                                      case_ser_calculated,
                                    product.g_k_2_5                                          g_k_2_5_blinding_status,
                                    nvl(event.e_i_9, '-')                                    e_i_9_country,
                                    c_1_3                                                    c_1_3_source,
                                    c_5_3                                                    c_5_3_study_id,
                                    case
                                        when d_2_2a is not null then -- Age  
                                            d_2_2a
                                            || ' '
                                            || d_2_2b
                                        when d_2_2_1a is not null then -- Gestation period  
                                            d_2_2_1a
                                            || ' '
                                            || d_2_2_1b
                                    end                                                      patient_age,
                                    d_5                                                      d_5_patient_sex,
                                    d_1_1_4                                                  d_1_4_patient_subj_number,
                                    case
                                        when g_k_2_5 = 'Yes' then
                                            'BLINDED'
                                        else
                                            (
                                                select
                                                    product
                                                from
                                                    view_products
                                                where
                                                    product_id = product.product_id
                                            )
                                    end                                                      g_k_2_5_product,
                                    case
                                        when g_k_2_5 = 'Yes' then
                                            'BLINDED'
                                        else
                                            (
                                                select
                                                    listagg(distinct g_k_4_r_9_1, ', ' on overflow truncate)
                                                from
                                                    view_gom_e2br3_g_k_4_r
                                                where
                                                        view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                                    and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                                    and view_gom_e2br3_g_k_4_r.product_id = product.id
                                            )
                                    end                                                      g_k_4_r_9_1_drug_form,
                                    case
                                        when g_k_2_5 = 'Yes' then
                                            'BLINDED'
                                        else
                                            (
                                                select
                                                    listagg(distinct nvl(g_k_4_r_10_1_codelist, g_k_4_r_10_1),
                                                                     ', ' on overflow truncate)
                                                from
                                                    view_gom_e2br3_g_k_4_r
                                                where
                                                        view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                                    and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                                    and view_gom_e2br3_g_k_4_r.product_id = product.id
                                            )
                                    end                                                      g_k_4_r_product_route,
                                    case
                                        when g_k_2_5 = 'Yes' then
                                            'BLINDED'
                                        else
                                            (
                                                select
                                                    listagg(distinct g_k_4_r_1a
                                                                     || decode(g_k_4_r_1b, null, null, ' ')
                                                                     || g_k_4_r_1b
                                                                     || decode(g_k_4_r_2, null, null, ' ')
                                                                     || g_k_4_r_2
                                                                     || decode(g_k_4_r_3, null, null, ' ')
                                                                     || g_k_4_r_3,
                                                                     ', ' on overflow truncate)
                                                from
                                                    view_gom_e2br3_g_k_4_r
                                                where
                                                        view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                                    and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                                    and view_gom_e2br3_g_k_4_r.product_id = product.id
                                            )
                                    end                                                      g_k_2_4_r_product_dose_and_freq,
                                    (
                                        select
                                            listagg(distinct g_k_2_3_r_3a
                                                             || ' '
                                                             || g_k_2_3_r_3b, ', ' on overflow truncate)
                                        from
                                            view_gom_e2br3_g_k_2_3_r
                                        where
                                                view_gom_e2br3_g_k_2_3_r.master_id = gm.master_id
                                            and view_gom_e2br3_g_k_2_3_r.revision = gm.revision
                                            and view_gom_e2br3_g_k_2_3_r.product_id = product.id
                                    )                                                        product_strength,
                                    (
                                        select
                                            listagg(distinct g_k_4_r_4
                                                             || decode(g_k_4_r_5, null, null, ' to ' || g_k_4_r_5),
                                                             ', ' on overflow truncate)
                                        from
                                            view_gom_e2br3_g_k_4_r
                                        where
                                                view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                            and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                            and view_gom_e2br3_g_k_4_r.product_id = product.id
                                    )                                                        g_k_4_r_treatment_dates,
                                    (
                                        select
                                            listagg(distinct g_k_4_r_6a
                                                             || decode(g_k_4_r_6b, null, null, ' ' || g_k_4_r_6b),
                                                             ', ' on overflow truncate)
                                        from
                                            view_gom_e2br3_g_k_4_r
                                        where
                                                view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                            and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                            and view_gom_e2br3_g_k_4_r.product_id = product.id
                                    )                                                        g_k_4_r_treatment_duration,
                                    event.e_i_4                                              e_i_4_event_onset_date,
                                    (
                                        select
                                            pt_name
                                        from
                                            meddra_pref_term
                                        where
                                                pt_code = event.pt_code
                                            and meddra_version = 27
                                            and language_code = 'EN'
                                    )                                                        e_i_2_1b_event_pt,
                                    case
                                        when e_i_3_2a = 'Yes'
                                             or e_i_3_2b = 'Yes'
                                             or e_i_3_2c = 'Yes'
                                             or e_i_3_2d = 'Yes'
                                             or e_i_3_2e = 'Yes'
                                             or e_i_3_2f = 'Yes' then
                                            'Serious'
                                        else
                                            'Non-serious'
                                    end                                                      e_i_3_2_event_seriousness,
                                    e_i_7                                                    e_i_7_event_outcome,
                                    case c_1_4
                                        when null then
                                            '19000101'
                                        else
                                            c_1_4
                                    end                                                      c_1_4_case_receipt_date,
                                    event.e_i_2_1b_soc                                       e_i_2_1b_event_soc,
                                    event.soc_code                                           event_soc_code,
                                    product.product_id                                       product_id,
                                    g_k_2_5                                                  g_k_2_5_blinded,
                                    g_k_2_2                                                  product_as_reported,
                                    d_2_1                                                    d_2_1_patient_dob,
                                    g_k_8                                                    g_k_8_drug_action_taken,
                                    event.e_i_1_2                                            e_i_1_2_ae_verbatim_reported,
                                    e_i_5                                                    e_i_5_event_stop_date,
                                    e_i_2_1b                                                 e_i_2_1b_event_llt,
                                    d_2_3                                                    d_2_3_patient_age_group,
                                    c_1_5                                                    c_1_5_case_receive_date,
                                    c_5_4                                                    c_5_4_study_type,
                                    e_i_intensity                                            e_i_intensity,
                                    c_5_1_r_1                                                c_5_1_r_1_eudract_no,
                                    h_4                                                      h_4_company_comment,
                                    event.e_i_3_2a,
                                    event.e_i_3_2b,
                                    event.e_i_3_2c,
                                    event.e_i_3_2d,
                                    event.e_i_3_2e,
                                    event.e_i_3_2f,
                                    event.llt_code,
                                    event.pt_code,
                                    alert_term                                               event_alert_term,
                                    always_serious_term                                      event_always_serious_term,
                                    gm.revision,
                                    event.id                                                 event_id,
                                    product.id                                               prod_id,
                                    (
                                        select
                                            hlgt_name
                                        from
                                            meddra_hlgt_pref_term
                                        where
                                                hlgt_code = event.hlgt_code
                                            and meddra_version = 27
                                            and language_code = 'EN'
                                    )                                                        hlgt_name,
                                    event.hlgt_code                                          event_hlgt_code,
                                    event.hlt_code                                           event_hlt_code,
                                    (
                                        select
                                            hlt_name
                                        from
                                            meddra_hlt_pref_term
                                        where
                                                hlt_code = event.hlt_code
                                            and meddra_version = 27
                                            and language_code = 'EN'
                                    )                                                        hlt_name,
                                    narrative.h_1                                            narrative,
                                    (
                                        select
                                            keyword
                                        from
                                            gom_process_master_x_keywords
                                        where
                                                master_id = gm.master_id
                                            and context = 'PREGNANT'
                                            and rownum = 1
                                    )                                                        pregnant,
                                    (
                                        select
                                            listagg(mpt.pt_name, ', ' on overflow truncate) within group(
                                            order by
                                                r.id asc
                                            )
                                        from
                                                 meddra_pref_term mpt
                                            join view_gom_e2br3_d_7_1_r r on r.master_id = gm.master_id
                                                                             and r.revision = gm.revision
                                                                             and mpt.pt_code = r.pt_code
                                        where
                                                meddra_version = 27
                                            and language_code = 'EN'
                                    )                                                        medical_history_pt,
                                    event.e_i_6a
                                    || decode(event.e_i_6b, null, null, ' ' || event.e_i_6b) event_duration,
                                    event.e_i_8                                              medically_confirmed,
                                    event.e_i_onset_latency                                  event_onset_latency,
                                    (
                                        select
                                            listagg(t.hlt_name, ', ' on overflow truncate) within group(
                                            order by
                                                r.id asc
                                            )
                                        from
                                                 meddra_hlt_pref_term t
                                            join view_gom_e2br3_d_7_1_r r on t.hlt_code = r.hlt_code
                                                                             and r.master_id = gm.master_id
                                                                             and r.revision = gm.revision
                                        where
                                                meddra_version = 27
                                            and language_code = 'EN'
                                    )                                                        medical_history_hlt,
                                    (
                                        select
                                            listagg(t.hlgt_name, ', ' on overflow truncate) within group(
                                            order by
                                                r.id asc
                                            )
                                        from
                                                 meddra_hlgt_pref_term t
                                            join view_gom_e2br3_d_7_1_r r on t.hlgt_code = r.hlgt_code
                                                                             and r.master_id = gm.master_id
                                                                             and r.revision = gm.revision
                                        where
                                                meddra_version = 27
                                            and language_code = 'EN'
                                    )                                                        medical_history_hlgt,
                                    product.g_k_1                                            g_k_1_product_role,
                                    (
                                        select
                                            listagg(x.keyword, ', ' on overflow truncate)
                                        from
                                            gom_process_master_x_keywords x
                                        where
                                                x.master_id = gm.master_id
                                            and x.context = 'CLASSIFICATION'
                                    )                                                        classifications,
                                    (
                                        select
                                            d_9_1
                                        from
                                            gom_e2br3_d
                                        where
                                                master_id = gm.master_id
                                            and revision = gm.revision
                                    )                                                        date_of_death,
                                    (
                                        select
                                            listagg(d_9_2_r_1b, ', ' on overflow truncate)
                                        from
                                            view_gom_e2br3_d_9_2_r x
                                        where
                                                x.master_id = gm.master_id
                                            and x.revision = gm.revision
                                    )                                                        death_cause_reported_llt,
                                    (
                                        select
                                            listagg(d_9_4_r_1b, ', ' on overflow truncate)
                                        from
                                            view_gom_e2br3_d_9_4_r x
                                        where
                                                x.master_id = gm.master_id
                                            and x.revision = gm.revision
                                    )                                                        death_cause_determined_llt,
                                    (
                                        select
                                            listagg(datasheet_name
                                                    || ': '
                                                    ||(
                                                select
                                                    lv_charval1 a
                                                from
                                                    gom_lv
                                                where
                                                        lv_refid = 520
                                                    and lv_numval1 = assessment
                                            ), ', ' on overflow truncate)
                                        from
                                            gom_event_listedness x
                                        where
                                                x.master_id = gm.master_id
                                            and x.revision = gm.revision
                                            and product_id = product.id
                                            and event_id = event.id
                                    )                                                        datasheet_listedness,
                                    g_k_8_r3_display_value                                   g_k_8_drug_action_taken_r3,
                                    (
                                        select
                                            m.mpd_pi_id
                                        from
                                                 gom_e2br3_g_k d
                                            join map_reported_term m on m.map_reported_term_id = d.map_reported_term_id
                                        where
                                            d.id = product.id
                                    )                                                        mpd_pi_id,
                                    drug_name_override,
                                    d_2_2a,
                                    d_2_2b,
                                    e_i_6a,
                                    e_i_6b,
                                    central_receipt_date
--                                            strength.g_k_2_3_r_3a ||' '||strength.g_k_2_3_r_3b as prod_strength
                                from
                                    gom_process_master gm
                                    left join gom_e2br3_c_5_1_r on gom_e2br3_c_5_1_r.master_id = gm.master_id
                                                                   and gom_e2br3_c_5_1_r.revision = gm.revision
                                                                   and c_5_1_r_2 = 'EU'
                                    left join view_gom_e2br3_g_k product on product.master_id = gm.master_id
                                                                            and product.revision = gm.revision
                                                                            and g_k_1 in ( 'Suspect', 'Drug Not Administered', 'Interacting'
                                                                            )
                                    left join view_gom_e2br3_e   event on event.master_id = gm.master_id
                                                                        and event.revision = gm.revision
                                    left join view_gom_e2br3_d   patient on patient.master_id = gm.master_id
                                                                          and patient.revision = gm.revision
                                    join view_gom_e2br3_c   case on case.master_id = gm.master_id
                                                                  and case.revision = gm.revision
                                    left join view_gom_e2br3_h   narrative on narrative.master_id = gm.master_id
                                                                            and narrative.revision = gm.revision 
--                                           LEFT JOIN VIEW_GOM_E2BR3_G_K_2_3_R strength ON strength.master_id = gm.master_id
--                                            AND strength.revision = gm.revision
                                where
                                        nvl(gm.master_deactivated, 0) = 0
                                    and gm.master_wf_id = 901
                            ) main
                            left join  -- Substance- and substance groups
                             (
                                select distinct
                                    l.mpd_pi_id,
                                    listagg(distinct s.substance_preferred_name, ', ' on overflow truncate) substance_preferred_name,
                                    listagg(distinct mg.master_title, ', ' on overflow truncate)            substance_group_name
                                from
                                         halo.mpd_pi_link_mp l
                                    join mpd_mp mp
                                    join mpd_mp_pp pp
                                    join mpd_mp_pp_ing ing
                                    join mpd_substance      s  
                                                                -- Substance groups 
                                    left join mpd_substance_group_substance gs
                                    join mpd_substance_group msg
                                    join gom_process_master mg on mg.master_id = msg.master_id
                                                                  and mg.revision = msg.revision
                                                                  and mg.current_revision = 1
                                                                  and nvl(mg.master_deactivated, 0) = 0 on msg.mpd_substance_group_id = gs.mpd_substance_group_id
                                                                  on s.mpd_substance_id = gs.mpd_substance_id on ing.mpd_substance_id = s.mpd_substance_id
                                                                  on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id on mp.mpd_mp_id = pp.mpd_mp_id
                                                                  on mp.mpd_mp_id = l.mpd_mp_id
                                group by
                                    l.mpd_pi_id
                            ) api on api.mpd_pi_id = main.mpd_pi_id 
                    /* If multiple causality assessments, then take max - that will result in worst case (Reasaonable possibility > Not Reasonable possibility) */ 
                    /* Determined causality - Default to determined if no causality source is defined */
                            left join (
                                select
                                    g_k_9_i_2_r_3,
                                    g_k_9_i_2_r_listedness,
                                    g_k_9_i_2_r_3_eu,
                                    master_id,
                                    revision,
                                    product_id,
                                    event_id,
                                    ae_rechallenge,
                                    ae_dechallenge,
                                    g_k_9_i_3_1a,
                                    g_k_9_i_3_1b,
                                    g_k_9_i_3_2a,
                                    g_k_9_i_3_2b,
                                    row_number()
                                    over(partition by master_id, revision, product_id, event_id, as_reported
                                         order by
                                             g_k_9_i_2_r_3 desc nulls last
                                    ) rn
                                from
                                    view_gom_e2br3_g_k_9_i
                                where
                                    nvl(as_reported, 0) = 0
                            ) prod_event on main.prod_id = prod_event.product_id
                                            and main.event_id = prod_event.event_id
                                            and main.master_id = prod_event.master_id
                                            and main.revision = prod_event.revision
                                            and prod_event.rn = 1 /* Prevent dup. rows if more than one determined causality row exists */
                    /* Reported causality */
                            left join (
                                select
                                    g_k_9_i_2_r_3,
                                    g_k_9_i_2_r_listedness,
                                    g_k_9_i_2_r_3_eu,
                                    master_id,
                                    revision,
                                    product_id,
                                    event_id,
                                    g_k_9_i_3_1a,
                                    g_k_9_i_3_1b,
                                    g_k_9_i_3_2a,
                                    g_k_9_i_3_2b,
                                    row_number()
                                    over(partition by master_id, revision, product_id, event_id, as_reported
                                         order by
                                             g_k_9_i_2_r_3 desc nulls last
                                    ) rn
                                from
                                    view_gom_e2br3_g_k_9_i
                                where
                                    as_reported = 1
                            ) prod_event_reported on main.prod_id = prod_event_reported.product_id
                                                     and main.event_id = prod_event_reported.event_id
                                                     and main.master_id = prod_event_reported.master_id
                                                     and main.revision = prod_event_reported.revision
                                                     and prod_event_reported.rn = 1 /* Prevent dup. rows if more than one determined causality row exists */
                        where
                                main.master_id = v_master_list(indx).master_id
                            and main.revision = v_master_list(indx).revision
                    ) src on ( src.master_id = tgt.master_id
                               and src.revision = tgt.revision
                               and src.event_id = tgt.event_id
                               and src.prod_id = tgt.prod_id )
                    when matched then update
                    set tgt.master_createtime = src.master_createtime,
                        tgt.c_1_1_case_number = src.c_1_1_case_number,
                        tgt.c_1_3_source = src.c_1_3_source,
                        tgt.case_initial_receipt_date = src.case_initial_receipt_date,
                        tgt.case_latest_receipt_date = src.case_latest_receipt_date,
                        tgt.c_5_4_study_type = src.c_5_4_study_type,
                        tgt.evt_ser_calculated = src.evt_ser_calculated,
                        tgt.c_5_3_study_id = src.c_5_3_study_id,
                        tgt.c_5_1_r_1_eudract_no = src.c_5_1_r_1_eudract_no,
                        tgt.case_ser_calculated = src.case_ser_calculated,
                        tgt.e_i_2_1b_event_soc = src.e_i_2_1b_event_soc,
                        tgt.event_soc_code = src.event_soc_code,
                        tgt.e_i_9_country = src.e_i_9_country,
                        tgt.patient_age = src.patient_age,
                        tgt.d_5_patient_sex = src.d_5_patient_sex,
                        tgt.d_1_4_patient_subj_number = src.d_1_4_patient_subj_number,
                        tgt.d_2_1_patient_dob = src.d_2_1_patient_dob,
                        tgt.d_2_3_patient_age_group = src.d_2_3_patient_age_group,
                        tgt.years_nummeric = src.years_nummeric,
                        tgt.product_id = src.product_id,
                        tgt.g_k_2_5_product = src.g_k_2_5_product,
                        tgt.g_k_2_5_blinded = src.g_k_2_5_blinded,
                        tgt.product_as_reported = src.product_as_reported,
                        tgt.g_k_2_5_blinding_status = src.g_k_2_5_blinding_status,
                        tgt.g_k_4_r_9_1_drug_form = src.g_k_4_r_9_1_drug_form,
                        tgt.g_k_4_r_product_route = src.g_k_4_r_product_route,
                        tgt.g_k_2_4_r_product_dose_and_freq = src.g_k_2_4_r_product_dose_and_freq,
                        tgt.g_k_8_drug_action_taken = src.g_k_8_drug_action_taken,
                        tgt.g_k_4_r_treatment_dates = src.g_k_4_r_treatment_dates,
                        tgt.g_k_4_r_treatment_duration = src.g_k_4_r_treatment_duration,
                        tgt.e_i_2_1b_event_pt = src.e_i_2_1b_event_pt,
                        tgt.e_i_1_2_ae_verbatim_reported = src.e_i_1_2_ae_verbatim_reported,
                        tgt.e_i_3_2_event_seriousness = src.e_i_3_2_event_seriousness,
                        tgt.e_i_7_event_outcome = src.e_i_7_event_outcome,
                        tgt.e_i_4_event_onset_date = src.e_i_4_event_onset_date,
                        tgt.e_i_5_event_stop_date = src.e_i_5_event_stop_date,
                        tgt.e_i_2_1b_event_llt = src.e_i_2_1b_event_llt,
                        tgt.e_i_intensity = src.e_i_intensity,
                        tgt.g_k_9_i_event_listedness = src.g_k_9_i_event_listedness,
                        tgt.g_k_9_i_event_causality = src.g_k_9_i_event_causality,
                        tgt.g_k_9_i_event_causality_reported = src.g_k_9_i_event_causality_reported,
                        tgt.g_k_9_i_event_causality_worst_case = src.g_k_9_i_event_causality_worst_case,
                        tgt.susar = src.susar,
                        tgt.g_k_9_i_drug_adm_to_event_interval = src.g_k_9_i_drug_adm_to_event_interval,
                        tgt.h_4_company_comment = src.h_4_company_comment,
                        tgt.g_k_9_i_2_r_3_eu_causality = src.g_k_9_i_2_r_3_eu_causality,
                        tgt.g_k_9_i_2_r_3_eu_reported_causality = src.g_k_9_i_2_r_3_eu_reported_causality,
                        tgt.g_k_9_i_2_r_3_eu_worst_causality = src.g_k_9_i_2_r_3_eu_worst_causality,
                        tgt.e_i_3_2a_serious_death = src.e_i_3_2a_serious_death,
                        tgt.e_i_3_2b_serious_lt = src.e_i_3_2b_serious_lt,
                        tgt.e_i_3_2c_serious_hosp = src.e_i_3_2c_serious_hosp,
                        tgt.e_i_3_2d_serious_disabling = src.e_i_3_2d_serious_disabling,
                        tgt.e_i_3_2e_serious_congenital_anomaly = src.e_i_3_2e_serious_congenital_anomaly,
                        tgt.e_i_3_2f_other = src.e_i_3_2f_other,
                        tgt.event_llt_code = src.event_llt_code,
                        tgt.event_pt_code = src.event_pt_code,
                        tgt.coded_indication = src.coded_indication,
                        tgt.ae_dechallenge = src.ae_dechallenge,
                        tgt.ae_rechallenge = src.ae_rechallenge,
                        tgt.lot_no = src.lot_no,
                        tgt.event_hlt_name = src.event_hlt_name,
                        tgt.event_hlgt_name = src.event_hlgt_name,
                        tgt.event_hlt_code = src.event_hlt_code,
                        tgt.event_hlgt_code = src.event_hlgt_code,
                        tgt.narrative = src.narrative,
                        tgt.pregnant = src.pregnant,
                        tgt.medical_history = src.medical_history,
                        tgt.event_duration = src.event_duration,
                        tgt.medically_confirmed = src.medically_confirmed,
                        tgt.event_onset_latency = src.event_onset_latency,
                        tgt.medical_history_hlt = src.medical_history_hlt,
                        tgt.medical_history_hlgt = src.medical_history_hlgt,
                        tgt.g_k_1_product_role = src.g_k_1_product_role,
                        tgt.classifications = src.classifications,
                        tgt.date_of_death = src.date_of_death,
                        tgt.death_cause_reported_llt = src.death_cause_reported_llt,
                        tgt.death_cause_determined_llt = src.death_cause_determined_llt,
                        tgt.datasheet_listedness = src.datasheet_listedness,
--TGT.EVENT_ID=SRC.EVENT_ID,
                        tgt.g_k_8_drug_action_taken_r3 = src.g_k_8_drug_action_taken_r3,
                        tgt.event_alert_term = src.event_alert_term,
                        tgt.event_always_serious_term = src.event_always_serious_term,
                        tgt.substance_preferred_name = src.substance_preferred_name,
                        tgt.substance_group_name = src.substance_group_name,
                        tgt.mpd_substance_id = src.mpd_substance_id,
                        tgt.substance_group_id = src.substance_group_id,
                        tgt.product_group = src.product_group,
                        tgt.drug_name_override = src.drug_name_override,
                        tgt.d_2_2a = src.d_2_2a,
                        tgt.d_2_2b = src.d_2_2b,
--TGT.PROD_ID=SRC.PROD_ID,
                        tgt.admin_first_dose_to_event_interval_number = src.admin_first_dose_to_event_interval_number,
                        tgt.admin_first_dose_to_event_interval_unit = src.admin_first_dose_to_event_interval_unit,
                        tgt.admin_last_dose_to_event_interval_number = src.admin_last_dose_to_event_interval_number,
                        tgt.admin_last_dose_to_event_interval_unit = src.admin_last_dose_to_event_interval_unit,
                        tgt.event_duration_number = src.event_duration_number,
                        tgt.event_duration_unit = src.event_duration_unit,
                        tgt.central_receipt_date = src.central_receipt_date,
                        tgt.case_country = src.case_country,
                        tgt.e2b_references = src.e2b_references,
                        tgt.keywords = src.keywords,
                        tgt.completion_date = src.completion_date,
                        tgt.product_strength = src.product_strength
--                    WHERE
--                        SRC.LAST_MODIFY_DT <> TGT.LAST_MODIFY_DT
                    when not matched then
                    insert (
                        tgt.master_createtime,
                        tgt.master_id,
                        tgt.c_1_1_case_number,
                        tgt.c_1_3_source,
                        tgt.case_initial_receipt_date,
                        tgt.case_latest_receipt_date,
                        tgt.c_5_4_study_type,
                        tgt.evt_ser_calculated,
                        tgt.c_5_3_study_id,
                        tgt.c_5_1_r_1_eudract_no,
                        tgt.case_ser_calculated,
                        tgt.e_i_2_1b_event_soc,
                        tgt.event_soc_code,
                        tgt.e_i_9_country,
                        tgt.patient_age,
                        tgt.d_5_patient_sex,
                        tgt.d_1_4_patient_subj_number,
                        tgt.d_2_1_patient_dob,
                        tgt.d_2_3_patient_age_group,
                        tgt.years_nummeric,
                        tgt.product_id,
                        tgt.g_k_2_5_product,
                        tgt.g_k_2_5_blinded,
                        tgt.product_as_reported,
                        tgt.g_k_2_5_blinding_status,
                        tgt.g_k_4_r_9_1_drug_form,
                        tgt.g_k_4_r_product_route,
                        tgt.g_k_2_4_r_product_dose_and_freq,
                        tgt.g_k_8_drug_action_taken,
                        tgt.g_k_4_r_treatment_dates,
                        tgt.g_k_4_r_treatment_duration,
                        tgt.e_i_2_1b_event_pt,
                        tgt.e_i_1_2_ae_verbatim_reported,
                        tgt.e_i_3_2_event_seriousness,
                        tgt.e_i_7_event_outcome,
                        tgt.e_i_4_event_onset_date,
                        tgt.e_i_5_event_stop_date,
                        tgt.e_i_2_1b_event_llt,
                        tgt.e_i_intensity,
                        tgt.g_k_9_i_event_listedness,
                        tgt.g_k_9_i_event_causality,
                        tgt.g_k_9_i_event_causality_reported,
                        tgt.g_k_9_i_event_causality_worst_case,
                        tgt.susar,
                        tgt.g_k_9_i_drug_adm_to_event_interval,
                        tgt.h_4_company_comment,
                        tgt.g_k_9_i_2_r_3_eu_causality,
                        tgt.g_k_9_i_2_r_3_eu_reported_causality,
                        tgt.g_k_9_i_2_r_3_eu_worst_causality,
                        tgt.e_i_3_2a_serious_death,
                        tgt.e_i_3_2b_serious_lt,
                        tgt.e_i_3_2c_serious_hosp,
                        tgt.e_i_3_2d_serious_disabling,
                        tgt.e_i_3_2e_serious_congenital_anomaly,
                        tgt.e_i_3_2f_other,
                        tgt.event_llt_code,
                        tgt.event_pt_code,
                        tgt.revision,
                        tgt.coded_indication,
                        tgt.ae_dechallenge,
                        tgt.ae_rechallenge,
                        tgt.lot_no,
                        tgt.event_hlt_name,
                        tgt.event_hlgt_name,
                        tgt.event_hlt_code,
                        tgt.event_hlgt_code,
                        tgt.narrative,
                        tgt.pregnant,
                        tgt.medical_history,
                        tgt.event_duration,
                        tgt.medically_confirmed,
                        tgt.event_onset_latency,
                        tgt.medical_history_hlt,
                        tgt.medical_history_hlgt,
                        tgt.g_k_1_product_role,
                        tgt.classifications,
                        tgt.date_of_death,
                        tgt.death_cause_reported_llt,
                        tgt.death_cause_determined_llt,
                        tgt.datasheet_listedness,
                        tgt.event_id,
                        tgt.g_k_8_drug_action_taken_r3,
                        tgt.event_alert_term,
                        tgt.event_always_serious_term,
                        tgt.substance_preferred_name,
                        tgt.substance_group_name,
                        tgt.mpd_substance_id,
                        tgt.substance_group_id,
                        tgt.product_group,
                        tgt.drug_name_override,
                        tgt.d_2_2a,
                        tgt.d_2_2b,
                        tgt.prod_id,
                        tgt.admin_first_dose_to_event_interval_number,
                        tgt.admin_first_dose_to_event_interval_unit,
                        tgt.admin_last_dose_to_event_interval_number,
                        tgt.admin_last_dose_to_event_interval_unit,
                        tgt.event_duration_number,
                        tgt.event_duration_unit,
                        tgt.central_receipt_date,
                        tgt.case_country,
                        tgt.e2b_references,
                        tgt.keywords,
                        tgt.completion_date,
                        tgt.product_strength )
                    values
                        ( src.master_createtime,
                          src.master_id,
                          src.c_1_1_case_number,
                          src.c_1_3_source,
                          src.case_initial_receipt_date,
                          src.case_latest_receipt_date,
                          src.c_5_4_study_type,
                          src.evt_ser_calculated,
                          src.c_5_3_study_id,
                          src.c_5_1_r_1_eudract_no,
                          src.case_ser_calculated,
                          src.e_i_2_1b_event_soc,
                          src.event_soc_code,
                          src.e_i_9_country,
                          src.patient_age,
                          src.d_5_patient_sex,
                          src.d_1_4_patient_subj_number,
                          src.d_2_1_patient_dob,
                          src.d_2_3_patient_age_group,
                          src.years_nummeric,
                          src.product_id,
                          src.g_k_2_5_product,
                          src.g_k_2_5_blinded,
                          src.product_as_reported,
                          src.g_k_2_5_blinding_status,
                          src.g_k_4_r_9_1_drug_form,
                          src.g_k_4_r_product_route,
                          src.g_k_2_4_r_product_dose_and_freq,
                          src.g_k_8_drug_action_taken,
                          src.g_k_4_r_treatment_dates,
                          src.g_k_4_r_treatment_duration,
                          src.e_i_2_1b_event_pt,
                          src.e_i_1_2_ae_verbatim_reported,
                          src.e_i_3_2_event_seriousness,
                          src.e_i_7_event_outcome,
                          src.e_i_4_event_onset_date,
                          src.e_i_5_event_stop_date,
                          src.e_i_2_1b_event_llt,
                          src.e_i_intensity,
                          src.g_k_9_i_event_listedness,
                          src.g_k_9_i_event_causality,
                          src.g_k_9_i_event_causality_reported,
                          src.g_k_9_i_event_causality_worst_case,
                          src.susar,
                          src.g_k_9_i_drug_adm_to_event_interval,
                          src.h_4_company_comment,
                          src.g_k_9_i_2_r_3_eu_causality,
                          src.g_k_9_i_2_r_3_eu_reported_causality,
                          src.g_k_9_i_2_r_3_eu_worst_causality,
                          src.e_i_3_2a_serious_death,
                          src.e_i_3_2b_serious_lt,
                          src.e_i_3_2c_serious_hosp,
                          src.e_i_3_2d_serious_disabling,
                          src.e_i_3_2e_serious_congenital_anomaly,
                          src.e_i_3_2f_other,
                          src.event_llt_code,
                          src.event_pt_code,
                          src.revision,
                          src.coded_indication,
                          src.ae_dechallenge,
                          src.ae_rechallenge,
                          src.lot_no,
                          src.event_hlt_name,
                          src.event_hlgt_name,
                          src.event_hlt_code,
                          src.event_hlgt_code,
                          src.narrative,
                          src.pregnant,
                          src.medical_history,
                          src.event_duration,
                          src.medically_confirmed,
                          src.event_onset_latency,
                          src.medical_history_hlt,
                          src.medical_history_hlgt,
                          src.g_k_1_product_role,
                          src.classifications,
                          src.date_of_death,
                          src.death_cause_reported_llt,
                          src.death_cause_determined_llt,
                          src.datasheet_listedness,
                          src.event_id,
                          src.g_k_8_drug_action_taken_r3,
                          src.event_alert_term,
                          src.event_always_serious_term,
                          src.substance_preferred_name,
                          src.substance_group_name,
                          src.mpd_substance_id,
                          src.substance_group_id,
                          src.product_group,
                          src.drug_name_override,
                          src.d_2_2a,
                          src.d_2_2b,
                          src.prod_id,
                          src.admin_first_dose_to_event_interval_number,
                          src.admin_first_dose_to_event_interval_unit,
                          src.admin_last_dose_to_event_interval_number,
                          src.admin_last_dose_to_event_interval_unit,
                          src.event_duration_number,
                          src.event_duration_unit,
                          src.central_receipt_date,
                          src.case_country,
                          src.e2b_references,
                          src.keywords,
                          src.completion_date,
                          src.product_strength );
         /***********IMPORT DATA END LOG***********/
            exception
                when others then
                    for e_indx in 1..sql%bulk_exceptions.count loop
                        e_errno := sql%bulk_exceptions(e_indx).error_code;
                        e_msg := sqlerrm(-e_errno)
                                 || ' '
                                 || dbms_utility.format_error_backtrace;
                        e_idx := sql%bulk_exceptions(e_indx).error_index;
                        insert into halo.report_signal_schd_error_log (
                            sr_num,
                            master_id,
                            revision,
                            err_code,
                            err_msg,
                            db_object
                        ) values ( 1,
                                   v_master_list(e_idx).master_id,
                                   v_master_list(e_idx).revision,
                                   e_errno,
                                   e_msg,
                                   v_db_object );

                    end loop;
            end;

            d_rows_affected := d_rows_affected + sql%rowcount;
            commit;
        end loop;

        close master_id_list;
        begin
            update halo.report_signal_config_det
            set
                value = to_char(v_current_run, 'DD-MM-YY HH24:MI:SS')
            where
                    parameter = 'ICSR_REV_PL_LAST_RUN'
                and entity_id = z.entity_id;

            commit;
        exception
            when others then
                rollback;
                dbms_output.put_line(sqlerrm
                                     || ' '
                                     || sqlcode
                                     || ' ' || dbms_utility.format_error_backtrace);
--                PKG_MART_REPORT_DATA_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE UPDATING CURRENT DATE IN TABLE REPORT_SIGNAL_CONFIG_DET '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
        end;
    /***********************END OF MERGE************/
--        PKG_MART_REPORT_DATA_IMPORT.PROC_MART_ACTIVITY_LOG('ACTIVITY STATUS : END INCREMENTAL SUCCESSFULLY. TOTAL '||D_ROWS_AFFECTED|| ' ROWS UPDATED. ');

        dbms_output.put_line('Completed run for entity id '
                             || z.entity_id
                             || '. Rows: '
                             || d_rows_affected || '. ');

    end loop;

exception
    when others then
        dbms_output.put_line(sqlerrm
                             || ' '
                             || sqlcode
                             || ' ' || dbms_utility.format_error_backtrace);
--            PKG_MART_REPORT_DATA_IMPORT.PROC_MART_ERROR_LOG('ERROR IN PROCEDURE'
--                                                            || ' '
--                                                            || SQLERRM
--                                                            || ' '
--                                                            || SQLCODE
--                                                            || ' '
--                                                            || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
end;
/

