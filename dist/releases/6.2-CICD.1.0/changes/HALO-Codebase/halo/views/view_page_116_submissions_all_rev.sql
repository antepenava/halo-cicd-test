-- liquibase formatted sql
-- changeset HALO:1764329062090 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_116_submissions_all_rev.sql
-- sqlcl_snapshot src/database/halo/views/view_page_116_submissions_all_rev.sql:null:d8d96c0f97155b9c237474c6dae370e5fad74b02:create

create or replace force editionable view halo.view_page_116_submissions_all_rev (
    master_id,
    icsr_c_1_1,
    revision,
    master_title,
    icsr_id,
    type,
    type_id,
    organization,
    orgentity_id,
    product,
    master_product_id,
    territory,
    study,
    process,
    workflow,
    wf_id,
    destination,
    master_orgentity_dest_id,
    final_approved,
    p116_rule,
    p116_downgrade_auto_sched_flag,
    p116_event,
    p116_serious,
    p116_fatal,
    p116_lifethreatening,
    p116_causality,
    p116_listedness,
    p116_device_problem_code,
    p116_deadline,
    p116_submission_date,
    p116_authority_confirmation_date,
    p116_no_submission_required,
    p116_other_no_sub_reason,
    p116_late_submission,
    p116_other_late_reason,
    p116_downgrade,
    p116_generate_blinded,
    p116_generate_with_privacy,
    p116_sdb_submission_id,
    p116_submission_ack_received,
    p116_submission_status_code,
    p116_submission_status_message,
    domesticforeign,
    p116_exp_criteria,
    p116_e_i_9_country_of_occurrence,
    p116_version,
    p116_initial_submission,
    master_workflow_complete
) as
    select
        gm.master_id                                        as master_id,
        child_char255_10                                    as icsr_c_1_1,
        gm.revision                                         revision,
        gm.master_title                                     as master_title,
        gm.master_parent_id                                 as icsr_id,
        (
            select
                type
            from
                view_master_types
            where
                type_id = gm.master_type
        )                                                   as type,
        gm.master_type                                      type_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gm.master_orgentity_id = master_id
                and master_wf_id in ( 83, 1282 )
        )                                                   as organization,
        gm.master_orgentity_id                              orgentity_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gm.master_product_id = master_id
                and master_wf_id = 721
        )                                                   as product,
        gm.master_product_id                                as master_product_id,
        (
            select
                listagg(vt.territory, ', ')
            from
                     view_territories vt
                join gom_process_master_x_territory x on x.gxt_revision = gm.revision
                                                         and x.gxt_master_id = gm.master_id
                                                         and vt.territory_id = x.gxt_territory_id
        )                                                   as territory,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gm.master_study_id = master_id
                and master_wf_id = 401
        )                                                   as study,
        'SUBMISSIONS'                                       as process,
        (
            select
                wf_name
            from
                gom_wf
            where
                wf_id = gm.master_wf_id
        )                                                   as workflow,
        gm.master_wf_id                                     as wf_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gm.master_orgentity_dest_id = master_id
                and master_wf_id in ( 83, 1282 )
        )                                                   as destination,
        gm.master_orgentity_dest_id                         as master_orgentity_dest_id,
        decode(master_workflow_complete, 1, 'Yes', 'No')    as final_approved,
        child_num_20                                        as p116_rule,
        child_num_10                                        as p116_downgrade_auto_sched_flag,
        child_num_7                                         as p116_event,
        decode(child_num_12, 1, 'Yes', '')                  as p116_serious,
        decode(child_num_13, 1, 'Yes', '')                  as p116_fatal,
        decode(child_num_14, 1, 'Yes', '')                  as p116_lifethreatening,
        decode(child_num_8, 1, 'Yes', 0, 'No',
               null)                                        as p116_causality,
        decode(child_num_9, 1, 'Listed', 2, 'Unlisted',
               3, 'Unknown', null)                          as p116_listedness,
        child_num_11                                        as p116_device_problem_code,
        gm.master_duedate                                   as p116_deadline,
        child_date_1                                        as p116_submission_date,
        child_date_2                                        as p116_authority_confirmation_date,
        decode(child_num_1, 1, 'Yes', '')                   as p116_no_submission_required, 
    -- CHILD_NUM_4 as "P116_REASON_FOR_NO_SUBMISSION", 
        child_char255_3                                     as p116_other_no_sub_reason,
        decode(child_num_2, 1, 'Yes', '')                   as p116_late_submission, 
    -- CHILD_NUM_5 as "P116_REASON_FOR_LATE_SUBMISSION", 
        child_char255_2                                     as p116_other_late_reason,
        decode(child_num_21, 1, 'Yes', '')                  as p116_downgrade,
        decode(child_num_3, 1, 'Yes', 0, 'No',
               null)                                        as p116_generate_blinded,
        decode(child_num_6, 1, 'Yes', 0, 'No',
               null)                                        as p116_generate_with_privacy,
        child_char255_1                                     as p116_sdb_submission_id,
        child_char255_5                                     as p116_submission_ack_received,
        child_char255_6                                     as p116_submission_status_code,
        child_char4000_1                                    as p116_submission_status_message,
        case
            when (
                select
                    count(1)
                from
                    gom_process_master_x_territory subm_terr
                where
                        subm_terr.gxt_revision = gm.revision
                    and subm_terr.gxt_master_id = gm.master_id
                    and subm_terr.gxt_territory_id = child_num_15
            ) > 0 then
                'Domestic'
            else
                'Foreign'
        end                                                 dom_foreign,
        (
            select
                lv_charval2
            from
                (
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                        lv_refid = 607
                    union all
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                        lv_refid = 502
                    union all
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 501
                        and lv_charval1 = 'NI'
                )
            where
                lv_charval1 = child_char255_11
        )                                                   as p116_exp_criteria,
        child_num_15                                        as p116_e_i_9_country_of_occurrence,
        child_num_17                                        as p116_version,
        child_num_18                                        as p116_initial_submission,
        decode(gm.master_workflow_complete, 1, 'Yes', 'No') as master_workflow_complete
    from
             gom_process_master gm
        join gom_process_child on gm.master_id = child_id
                                  and page_id = 116
                                  and child_revision = gm.revision
    where
        gm.master_parent_id in (
            select
                master_id
            from
                gom_process_master
            having
                max(nvl(master_deactivated, 0)) = 0
            group by
                master_id
        )
        and gm.master_id in (
            select
                master_id
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
        );

