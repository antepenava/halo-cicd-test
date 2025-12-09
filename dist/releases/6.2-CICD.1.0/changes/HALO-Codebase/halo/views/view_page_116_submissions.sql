-- liquibase formatted sql
-- changeset HALO:1764329061797 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_116_submissions.sql
-- sqlcl_snapshot src/database/halo/views/view_page_116_submissions.sql:null:02d119c050e862fd42ffea8af9c2b045583cbe46:create

create or replace force editionable view halo.view_page_116_submissions (
    master_id,
    revision,
    current_revision,
    actual_submission_date,
    authority_confirmation_date,
    no_submission,
    reason_for_no_submission,
    no_submission_other_reason,
    late_submission,
    reason_for_late_submission,
    late_other_reasons,
    downgrade_report,
    autoscheduling_rule_id,
    rule_obsolete_flag,
    submission_version,
    initial_submission_id,
    case_number,
    country_of_occurrence,
    event,
    serious,
    fatal,
    lifethreatening,
    related,
    listedness,
    device_problem_code,
    case_fulfil_the_local_criteria_for_an_exp_report,
    report_nullification_amendment,
    generate_blinded,
    generate_without_personal_identifiable_information,
    safety_database_submission_id,
    acknowledgment_date,
    submission_status_code,
    submission_status_message
) as
    select
        gpc.child_id                       as master_id,
        gpc.child_revision                 as revision,
        gpc.child_current_revision         as current_revision,
        gpc.child_date_1                   as actual_submission_date,
        gpc.child_date_2                   as authority_confirmation_date,
        gpc.child_num_1                    as no_submission,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 101
                and lv_numval1 = gpc.child_num_4
        )                                  as reason_for_no_submission,
        gpc.child_char255_3                as no_submission_other_reason,
        gpc.child_num_2                    as late_submission,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 100
                and lv_numval1 = gpc.child_num_5
        )                                  as reason_for_late_submission,
        gpc.child_char255_2                as late_other_reasons,
        gpc.child_num_21                   as downgrade_report,
        gpc.child_num_20                   as autoscheduling_rule_id,
        gpc.child_num_10                   as rule_obsolete_flag,
        gpc.child_num_17                   as submission_version,
        gpc.child_num_18                   as initial_submission_id,
        gpc.child_char255_10               as case_number,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1
                and lv_numval1 = gpc.child_num_15
        )                                  as country_of_occurrence,
        (
            select
                llt.llt_name
                || ' ('
                || llt.llt_code
                || ')'
            from
                meddra_low_level_term llt
            where
                    llt.llt_code = gpc.child_num_7
                and to_char((
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                )) = to_char(llt.meddra_version)
                and llt.language_code = 'EN'
        )                                  as event,
        gom_decode_yesno(gpc.child_num_12) as serious,
        gom_decode_yesno(gpc.child_num_13) as fatal,
        gom_decode_yesno(gpc.child_num_14) as lifethreatening,
        gom_decode_yesno(gpc.child_num_8)  as related,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 520
                and lv_numval1 = gpc.child_num_9
        )                                  as listedness,
        'Not in scope'                     as device_problem_code,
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
                lv_charval1 = gpc.child_char255_11
        )                                  as case_fulfil_the_local_criteria_for_an_exp_report,
        decode(gpc.child_num_19, 1, 'Nullification', 2, 'Amendment',
               null)                       as report_nullification_amendment,
        decode(gpc.child_num_3, 1, 'YES', 2, 'NA',
               0, 'NO')                    as generate_blinded,
        gom_decode_yesno(gpc.child_num_6)  as generate_without_personal_identifiable_information,
        gpc.child_char255_1                as safety_database_submission_id,
        gpc.child_char255_5                as acknowledgment_date,
        gpc.child_char255_6                as submission_status_code,
        gpc.child_char4000_1               as submission_status_message
    from
        gom_process_child gpc
    where
            child_current_revision = 1
        and page_id = 116;

