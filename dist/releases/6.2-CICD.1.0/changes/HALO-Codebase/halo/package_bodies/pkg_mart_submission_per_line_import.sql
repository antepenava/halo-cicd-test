-- liquibase formatted sql
-- changeset HALO:1764246404028 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_submission_per_line_import.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_submission_per_line_import.sql:null:ff9b5afc7d3a1179cb4198473055f1a3991d1d60:create

create or replace package body halo.pkg_mart_submission_per_line_import as
/******************************************************************************
    NAME:       PKG_MART_SUBMISSION_PER_LINE_IMPORT
    PURPOSE:    ETL Package for importing report data in Product table ICSR_SUBMISSION_PER_LINE
    AUTHOR:     Utkarsh

    Ver         Date        Author      Description
    ---------   ----------  ---------   ------------------------------------
    2.0         2025/07/15  Amit Kr.    HLP-13744: Performance Improvement: Added p_entity_id and p_fetch_size in proc_incr_load procedure
                                            Used TEMP_ICSR_XXXXXXX_AGG_REP_LOAD tables with pre-aggregated data
                                            Removed logging procedures proc_mart_activity_log & proc_mart_error_log
                                            Used PKG_DIM_AGG_REP_LOG package for activity log and error log
    1.0         2024/07/16  UKS         Created this Procedure
    
******************************************************************************/

    procedure proc_incr_load (
        p_entity_id  in number,
        p_fetch_size in number default 1
    ) is

        v_db_object     varchar2(4000) := 'PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_INCR_LOAD';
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
                master_coreprocess = 3
            and entity_id = p_entity_id;
            -- AND LAST_MODIFIED_DATE >= V_LAST_RUN;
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
                    merge into halo.icsr_submission_per_line tgt
                    using (
                        select
                            master_id,
                            revision,
                            (
                                select
                                    master_title
                                from
                                    halo.gom_process_master gpm2
                                where
                                        gpm2.master_id = (
                                            --                EXISTS(    --taking time
                                            select
                                                gpm1.master_orgentity_id
                                            from
                                                halo.gom_process_master gpm1
                                            where
                                                    gpm1.master_id = incident_master_id
                                                and gpm1.current_revision = 1
                                                and gpm1.entity_id = entity_id
                                                and gpm1.master_orgentity_id = gpm2.master_id
                                        )
                                    and gpm2.current_revision = 1
                                    and gpm2.entity_id = entity_id
                            ) as incident_master_orgentity_id,
                            submission_master_orgentity_id,
                            incident_master_id,
                            incident_revision,
                            submission_workflow,
                            entity_id,
                            incident_workflow,
                            submission_workflow_state,
                            (
                                case
                                    when exists (
                                        select
                                            1
                                        from
                                            halo.gom_process_master gpma
                                        where
                                                gpma.master_id = incident_master_id
                                            and gpma.master_workflow_complete = 1
                                            and gpma.master_deactivated != 1
                                    ) then
                                        'COMPLETED'
                                    else
                                        icsr_wf_task_name
                                end
                            ) as incident_workflow_state,
                            incident_assigned_user,
                            submissions_assigned_user,
                            submission_country_event_occurence,
                            submission_destination_type,
                            submission_form_type,
                            submission_receiver,
                            receiverid,
                            submission_actual_submission_date,
                            submission_due_date,
                            submission_product,
                            submission_seriousness,
                            submission_fatal,
                            submission_life_threatning,
                            submission_causality,
                            incident_causality_assessment,
                            submission_listedness,
                            -------------------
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
                                            gegk9i_i.master_id = incident_master_id
                                        and gegk9i_i.revision = incident_revision
                                        and gegk9i_i.entity_id = entity_id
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
                            ) as incident_listedness_d,
                            -------------------
                            --                                incident_listedness_d,
                            incident_sender_unique_report_id,
                            incident_sender_wwucid,
                            submission_authority_confirmation_date,
                            submission_ack_date,
                            submission_ack_code,
                            submission_ack_message,
                            submission_initial_submission_id,
                            submission_event_llt,
                            submission_license,
                            submission_autoscheduling_rule,
                            submission_license_application_authority_number,
                            submission_device_problem_code,
                            submission_nullification_ammendment,
                            submission_no_submission,
                            submission_no_submission_reason,
                            submission_no_submission_reason_other,
                            submission_late_submission,
                            submission_late_submission_reason,
                            submission_late_submission_reason_other,
                            submission_downgrade,
                            submission_generate_blinded,
                            submission_generate_with_privacy,
                            submission_safety_db_submission_id,
                            master_wf_id
                        from
                            (
                                select
                                    gpm.master_id                              as master_id,
                                    gpm.revision                               as revision,
                                    (
                                        select
                                            gpm1.master_title
                                        from
                                            halo.gom_process_master gpm1
                                        where
                                                nvl(gpm1.master_deactivated, 0) = 0
                                            and gpm1.current_revision = 1
                                            and gpm1.master_id = gpm.master_orgentity_id
                                        --                    AND gpm1.entity_id = gpm.entity_id
                                    )                                          as submission_master_orgentity_id,
                                    icsr_sub_inst.incident_master_id,
                                    (
                                        case
                                            when ( 161 ) in (
                                                select
                                                    gpm1.master_wf_id
                                                from
                                                    halo.gom_process_master gpm1
                                                where
                                                    gpm1.master_id = gpm.master_parent_id
                                            --                                                and rownum = 1
                                            ) then
                                                gpc.child_num_25
                                            else
                                                icsr_sub_inst.incident_revision
                                        end
                                    )                                          incident_revision,
                                    icsr_sub_inst.submission_workflow,
                                    gpm.entity_id                              as entity_id,
                                    icsr_sub_inst.incident_workflow,
                                    case
                                        when gpm.master_workflow_complete = 1
                                             and gpm.master_deactivated != 1 then
                                            'COMPLETED'
                                        else
                                            icsr_sub_inst.submission_workflow_state
                                    end                                        as submission_workflow_state,
                                    icsr_sub_inst.incident_assigned_user,
                                    icsr_sub_inst.icsr_wf_task_name,
                                    gpm.master_user_id                         as submissions_assigned_user,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv
                                        where
                                                lv_refid = 1
                                            and lv_numval1 = gpc.child_num_15
                                    )                                          as submission_country_event_occurence,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv glv
                                        where
                                                lv_refid = 10
                                            and lv_numval1 = (
                                                select
                                                    gpm1.master_type
                                                from
                                                    halo.gom_process_master gpm1
                                                where
                                                        master_id = gpm.master_orgentity_dest_id
                                                    and current_revision = 1
                                            )
                                    )                                          as submission_destination_type,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv glv
                                        where
                                                lv_refid = 10
                                            and lv_numval1 = gpm.master_type
                                                --                    AND glv.entity_id = gpm.entity_id
                                    )                                          as submission_form_type,
                                    (
                                        select
                                            gpm1.master_title
                                        from
                                            halo.gom_process_master gpm1
                                        where
                                                gpm1.master_id = gpm.master_orgentity_dest_id
                                            and gpm1.revision = gpm.revision
                                            and gpm1.entity_id = gpm.entity_id
                                    )                                          as submission_receiver,
                                    (
                                        select
                                            gog.e2b_identifier
                                        from
                                            halo.gom_orgentities gog
                                        where
                                                gog.orgentities_id = gpm.master_orgentity_dest_id
                                            and current_revision = 1
                                    )                                          as receiverid,
                                    to_char(gpc.child_date_1, 'DD-MON-YYYY')   as submission_actual_submission_date,
                                    to_char(gpm.master_duedate, 'DD-MON-YYYY') as submission_due_date,
                                    (
                                        select
                                            master_title product
                                        from
                                            halo.gom_process_master
                                        where
                                                master_wf_id = 721 -- products
                                            and master_deactivated = 0
                                            and current_revision = 1
                                            and master_id = gpc.child_num_23
                                    )                                          as submission_product,
                                    --            gpc.child_num_23 as submission_product,
                                    decode(gpc.child_num_12, 1, 'Yes', 'No')   as submission_seriousness,
                                    decode(gpc.child_num_13, 1, 'Yes', 'No')   as submission_fatal,
                                    decode(gpc.child_num_14, 1, 'Yes', 'No')   as submission_life_threatning,
                                    decode(gpc.child_num_8, 1, 'Yes', 'No')    as submission_causality,
                                    icsr_sub_inst.incident_causality_assessment,
                                    decode(child_num_9, 1, 'Listed', 2, 'Unlisted',
                                           3, 'Unknown')                       as submission_listedness,
                                    icsr_sub_inst.incident_sender_unique_report_id,
                                    icsr_sub_inst.incident_sender_wwucid,
                                    to_char(child_date_2, 'DD-MON-YYYY')       as submission_authority_confirmation_date,
                                    --    to_char(child_char255_5, 'DD-MON-YYYY')
                                    child_char255_5                            as submission_ack_date, --check with Alok
                                    child_char255_6                            as submission_ack_code,
                                    child_char4000_1                           as submission_ack_message,
                                    child_num_18                               as submission_initial_submission_id,
                                    (
                                        select
                                            m.llt_name
                                            --                    || ' ('
                                            --                    || m.llt_code
                                            --                    || ')'
                                             a
                                        from
                                            halo.meddra_low_level_term m
                                        where
                                                m.language_code = 'EN'
                                            and m.llt_code = child_num_7
                                            and m.meddra_version = (
                                                select
                                                    max(m.meddra_version)
                                                from
                                                    halo.meddra_soc_term m
                                                where
                                                    m.meddra_version is not null
                                                    and m.language_code in ( 'EN' )
                                            )
                                    )                                          as submission_event_llt,
                                        --            child_num_24
                                    (
                                        select
                                            a
                                        from
                                            (
                                                select
                                                    gpm_l.master_title
                                                    || ' - '
                                                    || lic_type.type
                                                    || ' - '
                                                    || (
                                                        select
                                                            listagg(territory, ', ')
                                                        from
                                                            (
                                                                select
                                                                    lv_charval1 territory,
                                                                    lv_numval1  territory_id,
                                                                    reg.region_id,
                                                                    reg.region,
                                                                    lv_charval2,
                                                                    lv_charval3
                                                                from
                                                                    halo.gom_lv
                                                                    left join (
                                                                        select
                                                                            lv_charval1 region,
                                                                            lv_numval1  region_id
                                                                        from
                                                                            halo.gom_lv
                                                                        where
                                                                            lv_refid = 3
                                                                    ) reg on reg.region_id = gom_lv.lv_numval2
                                                                where
                                                                    gom_lv.lv_refid = 1
                                                            ) vt
                                                            --                                    halo.view_territories vt
                                                        where
                                                            territory_id in (
                                                                select
                                                                    gxt_territory_id
                                                                from
                                                                    halo.gom_process_master_x_territory x
                                                                where
                                                                        x.gxt_master_id = gpm_l.master_id
                                                                    and x.gxt_revision = gpm_l.revision
                                                            )
                                                    ) a,
                                                    gpm_l.master_id
                                                from
                                                         halo.gom_process_master_linked_records x
                                                    join halo.gom_process_master gpm_l on x.linked_master_id = gpm_l.master_id
                                                                                          and x.revision = halo.gom_current_prec_revision
                                                                                          (gpc.child_num_23)
                                                                                          and gpm_l.current_revision = 1
                                                    left join
                                                            --                            halo.view_master_types
                                                     (
                                                        select
                                                            lv_charval1 type,
                                                            lv_numval1  type_id,
                                                            lv_numval2  wf_id
                                                        from
                                                            halo.gom_lv
                                                        where
                                                            lv_refid = 10
                                                    )                       lic_type on gpm_l.master_type = lic_type.type_id
                                                                  and gpm_l.current_revision = 1
                                                                  and nvl(gpm_l.master_deactivated, 0) = 0
                                                where
                                                        gpm_l.master_wf_id = 801
                                                    and x.master_id = gpc.child_num_23
                                                union
                                                select
                                                    gpm_l.master_title
                                                    || ' - '
                                                    || lic_type.type
                                                    || ' - '
                                                    || (
                                                        select
                                                            listagg(territory, ', ')
                                                        from
                                                            --                                    halo.view_territories vt
                                                            (
                                                                select
                                                                    lv_charval1 territory,
                                                                    lv_numval1  territory_id,
                                                                    reg.region_id,
                                                                    reg.region,
                                                                    lv_charval2,
                                                                    lv_charval3
                                                                from
                                                                    halo.gom_lv
                                                                    left join (
                                                                        select
                                                                            lv_charval1 region,
                                                                            lv_numval1  region_id
                                                                        from
                                                                            halo.gom_lv
                                                                        where
                                                                            lv_refid = 3
                                                                    ) reg on reg.region_id = gom_lv.lv_numval2
                                                                where
                                                                    gom_lv.lv_refid = 1
                                                            ) vt
                                                        where
                                                            territory_id in (
                                                                select
                                                                    gxt_territory_id
                                                                from
                                                                    halo.gom_process_master_x_territory x
                                                                where
                                                                        x.gxt_master_id = gpm_l.master_id
                                                                    and x.gxt_revision = gpm_l.revision
                                                            )
                                                    ) a,
                                                    gpm_l.master_id
                                                from
                                                    halo.gom_process_master gpm_l
                                                    left join
                                                        --                            halo.view_master_types
                                                     (
                                                        select
                                                            lv_charval1 type,
                                                            lv_numval1  type_id,
                                                            lv_numval2  wf_id
                                                        from
                                                            halo.gom_lv
                                                        where
                                                            lv_refid = 10
                                                    )                       lic_type on gpm_l.master_type = lic_type.type_id
                                                where
                                                        master_id = gpc.child_num_23
                                                    and current_revision = 1
                                            ) b
                                        where
                                            b.master_id = gpc.child_num_24
                                    )                                          as submission_license,
                                    (
                                        select
                                            master_title
                                        from
                                            halo.gom_process_master
                                        where
                                                master_id = child_num_20
                                            and revision = gpm.revision
                                            --                    AND entity_id = gpm.entity_id
                                    )                                          as submission_autoscheduling_rule,
                                    child_char255_15                           as submission_license_application_authority_number,
                                    (
                                        select
                                            lv_charval4
                                            || ' ('
                                            || lv_charval6
                                            || ')'
                                        from
                                            halo.gom_lv
                                        where
                                                lv_refid = 605
                                            and lv_numval1 = child_num_11
                                            and ( lv_charval7 = '01'
                                                  or lv_charval7 is null )
                                    )                                          as submission_device_problem_code,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv
                                        where
                                                lv_refid = 504
                                            and lv_numval1 = gpc.child_num_19
                                    )                                          as submission_nullification_ammendment,
                                    decode(gpc.child_num_1, 1, 'Yes', 'No')    as submission_no_submission,
                                    --            child_num_4
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv
                                        where
                                                lv_refid = 101
                                            and lv_numval1 = gpc.child_num_4
                                    )                                          as submission_no_submission_reason,
                                    gpc.child_char255_3                        as submission_no_submission_reason_other,
                                    decode(gpc.child_num_2, 1, 'Yes', 'No')    as submission_late_submission,
                                    (
                                        select
                                            lv_charval1
                                        from
                                            halo.gom_lv
                                        where
                                                lv_refid = 100
                                            and lv_numval1 = gpc.child_num_5
                                    )                                          as submission_late_submission_reason,
                                    gpc.child_char255_2                        as submission_late_submission_reason_other,
                                    decode(gpc.child_num_21, 1, 'Yes', 'No')   as submission_downgrade,
                                    decode(gpc.child_num_3, 0, 'No', 1, 'Yes',
                                           2, 'NA', 3, 'Unknown', 4,
                                           'Not selected')                     as submission_generate_blinded,
                                    decode(gpc.child_num_6, 0, 'No', 1, 'Yes',
                                           2, 'Hide reporter details if consumer (R3 only)', 3, 'Hide reporter, show patient (R3 only)'
                                           , 4,
                                           'Not Selected')                     as submission_generate_with_privacy,
                                    gpc.child_char255_1                        as submission_safety_db_submission_id,
                                    gpm.master_wf_id
                                from
                                         halo.gom_process_master gpm
                                    join halo.temp_icsr_submission_agg_rep_load icsr_sub_inst on gpm.master_id = icsr_sub_inst.master_id
                                                                                                 and gpm.revision = icsr_sub_inst.revision
                                                                                                 and gpm.entity_id = icsr_sub_inst.entity_id
                                    left join halo.gom_process_child                 gpc on gpm.master_id = gpc.child_id
                                                                            and gpm.revision = gpc.child_revision
                                                                            and gpm.entity_id = gpc.entity_id
                                where
                                        gpm.master_coreprocess = 3
                                    and gpm.current_revision = 1
                                    and gpm.master_id = v_master_list(indx).master_id
                                    and gpm.revision = v_master_list(indx).revision
                                    and gpm.entity_id = p_entity_id
                            ) a
                    ) src on ( src.master_id = tgt.master_id
                               and src.revision = tgt.revision
                               and src.entity_id = tgt.entity_id )
                    when matched then update
                    set tgt.incident_master_orgentity_id = src.incident_master_orgentity_id,
                        tgt.submission_master_orgentity_id = src.submission_master_orgentity_id,
                        tgt.incident_master_id = src.incident_master_id,
                        tgt.incident_revision = src.incident_revision,
                        tgt.submission_workflow = src.submission_workflow,
                        tgt.incident_workflow = src.incident_workflow,
                        tgt.submission_workflow_state = src.submission_workflow_state,
                        tgt.incident_workflow_state = src.incident_workflow_state,
                        tgt.incident_assigned_user = src.incident_assigned_user,
                        tgt.submissions_assigned_user = src.submissions_assigned_user,
                        tgt.submission_country_event_occurence = src.submission_country_event_occurence,
                        tgt.submission_destination_type = src.submission_destination_type,
                        tgt.submission_form_type = src.submission_form_type,
                        tgt.submission_receiver = src.submission_receiver,
                        tgt.receiverid = src.receiverid,
                        tgt.submission_actual_submission_date = src.submission_actual_submission_date,
                        tgt.submission_due_date = src.submission_due_date,
                        tgt.submission_product = src.submission_product,
                        tgt.submission_seriousness = src.submission_seriousness,
                        tgt.submission_fatal = src.submission_fatal,
                        tgt.submission_life_threatning = src.submission_life_threatning,
                        tgt.submission_causality = src.submission_causality,
                        tgt.incident_causality_assessment = src.incident_causality_assessment,
                        tgt.submission_listedness = src.submission_listedness,
                        tgt.incident_listedness_d = src.incident_listedness_d,
                        tgt.incident_sender_unique_report_id = src.incident_sender_unique_report_id,
                        tgt.incident_sender_wwucid = src.incident_sender_wwucid,
                        tgt.submission_authority_confirmation_date = src.submission_authority_confirmation_date,
                        tgt.submission_ack_date = src.submission_ack_date,
                        tgt.submission_ack_code = src.submission_ack_code,
                        tgt.submission_ack_message = src.submission_ack_message,
                        tgt.submission_initial_submission_id = src.submission_initial_submission_id,
                        tgt.submission_event_llt = src.submission_event_llt,
                        tgt.submission_license = src.submission_license,
                        tgt.submission_autoscheduling_rule = src.submission_autoscheduling_rule,
                        tgt.submission_license_application_authority_number = src.submission_license_application_authority_number,
                        tgt.submission_device_problem_code = src.submission_device_problem_code,
                        tgt.submission_nullification_ammendment = src.submission_nullification_ammendment,
                        tgt.submission_no_submission = src.submission_no_submission,
                        tgt.submission_no_submission_reason = src.submission_no_submission_reason,
                        tgt.submission_no_submission_reason_other = src.submission_no_submission_reason_other,
                        tgt.submission_late_submission = src.submission_late_submission,
                        tgt.submission_late_submission_reason = src.submission_late_submission_reason,
                        tgt.submission_late_submission_reason_other = src.submission_late_submission_reason_other,
                        tgt.submission_downgrade = src.submission_downgrade,
                        tgt.submission_generate_blinded = src.submission_generate_blinded,
                        tgt.submission_generate_with_privacy = src.submission_generate_with_privacy,
                        tgt.submission_safety_db_submission_id = src.submission_safety_db_submission_id
                    when not matched then
                    insert (
                        tgt.master_id,
                        tgt.revision,
                        tgt.incident_master_orgentity_id,
                        tgt.submission_master_orgentity_id,
                        tgt.incident_master_id,
                        tgt.incident_revision,
                        tgt.submission_workflow,
                        tgt.entity_id,
                        tgt.incident_workflow,
                        tgt.submission_workflow_state,
                        tgt.incident_workflow_state,
                        tgt.incident_assigned_user,
                        tgt.submissions_assigned_user,
                        tgt.submission_country_event_occurence,
                        tgt.submission_destination_type,
                        tgt.submission_form_type,
                        tgt.submission_receiver,
                        tgt.receiverid,
                        tgt.submission_actual_submission_date,
                        tgt.submission_due_date,
                        tgt.submission_product,
                        tgt.submission_seriousness,
                        tgt.submission_fatal,
                        tgt.submission_life_threatning,
                        tgt.submission_causality,
                        tgt.incident_causality_assessment,
                        tgt.submission_listedness,
                        tgt.incident_listedness_d,
                        tgt.incident_sender_unique_report_id,
                        tgt.incident_sender_wwucid,
                        tgt.submission_authority_confirmation_date,
                        tgt.submission_ack_date,
                        tgt.submission_ack_code,
                        tgt.submission_ack_message,
                        tgt.submission_initial_submission_id,
                        tgt.submission_event_llt,
                        tgt.submission_license,
                        tgt.submission_autoscheduling_rule,
                        tgt.submission_license_application_authority_number,
                        tgt.submission_device_problem_code,
                        tgt.submission_nullification_ammendment,
                        tgt.submission_no_submission,
                        tgt.submission_no_submission_reason,
                        tgt.submission_no_submission_reason_other,
                        tgt.submission_late_submission,
                        tgt.submission_late_submission_reason,
                        tgt.submission_late_submission_reason_other,
                        tgt.submission_downgrade,
                        tgt.submission_generate_blinded,
                        tgt.submission_generate_with_privacy,
                        tgt.submission_safety_db_submission_id )
                    values
                        ( src.master_id,
                          src.revision,
                          src.incident_master_orgentity_id,
                          src.submission_master_orgentity_id,
                          src.incident_master_id,
                          src.incident_revision,
                          src.submission_workflow,
                          src.entity_id,
                          src.incident_workflow,
                          src.submission_workflow_state,
                          src.incident_workflow_state,
                          src.incident_assigned_user,
                          src.submissions_assigned_user,
                          src.submission_country_event_occurence,
                          src.submission_destination_type,
                          src.submission_form_type,
                          src.submission_receiver,
                          src.receiverid,
                          src.submission_actual_submission_date,
                          src.submission_due_date,
                          src.submission_product,
                          src.submission_seriousness,
                          src.submission_fatal,
                          src.submission_life_threatning,
                          src.submission_causality,
                          src.incident_causality_assessment,
                          src.submission_listedness,
                          src.incident_listedness_d,
                          src.incident_sender_unique_report_id,
                          src.incident_sender_wwucid,
                          src.submission_authority_confirmation_date,
                          src.submission_ack_date,
                          src.submission_ack_code,
                          src.submission_ack_message,
                          src.submission_initial_submission_id,
                          src.submission_event_llt,
                          src.submission_license,
                          src.submission_autoscheduling_rule,
                          src.submission_license_application_authority_number,
                          src.submission_device_problem_code,
                          src.submission_nullification_ammendment,
                          src.submission_no_submission,
                          src.submission_no_submission_reason,
                          src.submission_no_submission_reason_other,
                          src.submission_late_submission,
                          src.submission_late_submission_reason,
                          src.submission_late_submission_reason_other,
                          src.submission_downgrade,
                          src.submission_generate_blinded,
                          src.submission_generate_with_privacy,
                          src.submission_safety_db_submission_id );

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

end pkg_mart_submission_per_line_import;
/

