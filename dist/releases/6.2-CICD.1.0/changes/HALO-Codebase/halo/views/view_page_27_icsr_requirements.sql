-- liquibase formatted sql
-- changeset HALO:1764329065155 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_27_icsr_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_27_icsr_requirements.sql:null:dda08cfd9da545ece6519acde01b7e67fa1e5675:create

create or replace force editionable view halo.view_page_27_icsr_requirements (
    master_id,
    master_title,
    type,
    type_id,
    organization,
    orgentity_id,
    territory,
    study,
    process,
    workflow,
    wf_id,
    destination,
    master_orgentity_dest_id,
    creator,
    p27_regreq_icsr_blinding,
    p27_regreq_icsr_return,
    p27_regreq_icsr_med_conf,
    p27_regreq_not_admin,
    p27_regreq_causality,
    p27_regreq_icsr_territory,
    p27_regreq_icsr_domestic,
    p27_regreq_icsr_foreign,
    p27_regreq_icsr_eea,
    p27_regreq_icsr_outside_eea,
    p27_regreq_expedited_required,
    p27_deactive,
    p27_regreq_custom_tags,
    p27_internal_timeline,
    p27_regreq_impl_notes,
    p27_regreq_initial,
    p27_regreq_fu,
    p27_regreq_final,
    p27_regreq_listed_source,
    p27_regreq_listed,
    p27_regreq_unlisted,
    p27_regreq_families,
    p27_regreq_namedproducts,
    p27_regreq_prod_criteria,
    p27_study_cross_reporting,
    p27_regreq_namedstudies,
    p27_malfunction_public_health_threat,
    p27_regreq_icsr_fatal,
    p27_regreq_icsr_lt,
    p27_regreq_serious,
    p27_regreq_non_serious,
    p27_malfunction_tec,
    p27_regreq_other,
    p27_regreq_other_rep_criteria,
    p27_regreq_icsr_reportingformat,
    p27_regreq_icsr_reportingformat_other,
    p27_regreq_cioms_fu,
    p27_regreq_icsr_lit,
    p27_regreq_lit_to_lha,
    p27_regreq_icsr_investigator_submit,
    p27_regreq_icsr_submission_responsibility,
    p27_regreq_local_timelines,
    p27_regreq_no_local_interval,
    p27_regreq_no_local_interval_other,
    p27_regreq_timeline,
    p27_regreq_days,
    p27_regreq_timeline_definition,
    p27_regreq_timeline_definition_other,
    p27_regreq_days_definition,
    final_approved,
    p27_regreq_internal_format,
    p27_regreq_internal_format_other,
    region_id,
    p27_regreq_non_valid,
    revision,
    p27_effective_date,
    p27_other_specified,
    p27_regreq_lack_of_eff,
    p27_regreq_english_translation,
    p27_regreq_english,
    p27_regreq_notes,
    p27_regreq_url,
    p27_regreq_include_placebo,
    p27_published_date
) as
    select
        gm.master_id                                     as master_id,
        gm.master_title                                  as master_title,
        gm.type                                          as type,
        gm.master_type                                   type_id,
        gm.orgentity                                     as organization,
        gm.master_orgentity_id                           orgentity_id,
        gm.territory                                     as territory,
        gm.study                                         as study,
        gm.process                                       as process,
        gm.wf_name                                       as workflow,
        gm.master_wf_id                                  as wf_id,
        gm.dest_orgentity                                as destination,
        gm.master_orgentity_dest_id                      as master_orgentity_dest_id,
        (
            select
                wf_task_instance_login_user_id
            from
                gom_wf_task_instance
            where
                wf_task_instance_id in ( (
                    select
                        min(wf_task_instance_id)
                    from
                        gom_wf_task_instance
                    where
                            process_record_revision = child_revision
                        and wf_task_processrecordid = child_id
                ) )
        )                                                creator,
        decode(child_num_24, 1, 'Yes', 0, 'No',
               '')                                       as p27_regreq_icsr_blinding,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = to_number(child_char255_12)
        )                                                as p27_regreq_icsr_return,
        decode(child_char255_13, 1, 'Yes', '')           as p27_regreq_icsr_med_conf,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = to_number(child_char255_15)
        )                                                as p27_regreq_not_admin,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 18
                and lv_numval3 = 1
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_16, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_16, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_causality,
        child_num_18                                     p27_regreq_icsr_territory,
        decode(child_num_7, 1, 'Yes', '')                as p27_regreq_icsr_domestic,
        decode(child_num_8, 1, 'Yes', '')                as p27_regreq_icsr_foreign,
        decode(child_char255_7, 1, 'Yes', '')            as p27_regreq_icsr_eea,
        decode(child_char255_8, 1, 'Yes', '')            as p27_regreq_icsr_outside_eea,
        decode(child_num_29, 1, 'Yes', 0, 'No',
               null)                                     as p27_regreq_expedited_required,
        decode(child_char255_37, 1, 'Yes', '')           as p27_deactive,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 79
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_34, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_34, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_custom_tags,
        child_num_30                                     as p27_internal_timeline,
        child_char4000_9                                 as p27_regreq_impl_notes,
        decode(child_num_5, 1, 'Yes', '')                as p27_regreq_initial,
        decode(child_num_6, 1, 'Yes', '')                as p27_regreq_fu,
        decode(child_char255_38, 1, 'Yes', '')           as p27_regreq_final,
        (
            select
                lv_charval1 as rmm_typetitle
            from
                gom_lv
            where
                    lv_refid = 83
                and lv_numval1 = child_num_17
        )                                                as p27_regreq_listed_source,
        decode(child_num_23, 1, 'Yes', '')               as p27_regreq_listed,
        decode(child_num_11, 1, 'Yes', '')               as p27_regreq_unlisted,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id in (
                    select
                        regexp_substr(child_char4000_8, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_8, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_families,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id in (
                    select
                        regexp_substr(child_char4000_4, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_4, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_namedproducts,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 89
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_4, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_4, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_prod_criteria,
        (
            select
                lv_charval1 as rmm_typetitle
            from
                gom_lv
            where
                    lv_refid = 30
                and lv_numval1 = child_num_28
        )                                                as p27_study_cross_reporting,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id in (
                    select
                        regexp_substr(child_char4000_5, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_5, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_namedstudies,
        decode(child_num_16, 1, 'Yes', '')               as p27_malfunction_public_health_threat,
        decode(child_num_25, 1, 'Yes', '')               as p27_regreq_icsr_fatal,
        decode(child_num_26, 1, 'Yes', '')               as p27_regreq_icsr_lt,
        decode(child_num_15, 1, 'Yes', '')               as p27_regreq_serious,
        decode(child_num_13, 1, 'Yes', '')               as p27_regreq_non_serious,
        decode(child_num_20, 1, 'Yes', '')               as p27_malfunction_tec,
        decode(child_num_19, 1, 'Yes', '')               as p27_regreq_other,
        child_char4000_7                                 as p27_regreq_other_rep_criteria,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 in ( 201 )
                and lv_numval1 = child_num_3
        )                                                as p27_regreq_icsr_reportingformat,
        child_char255_32                                 as p27_regreq_icsr_reportingformat_other,
        decode(child_num_22, 1, 'Yes', '')               as p27_regreq_cioms_fu,
        decode(child_num_2, 1, 'Yes', '')                as p27_regreq_icsr_lit,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 78
                and lv_numval1 = child_num_27
        )                                                as p27_regreq_lit_to_lha,
        decode(child_char255_6, 1, 'Yes', 0, 'No',
               null)                                     as p27_regreq_icsr_investigator_submit,
        decode(child_num_12, 1, 'Yes', 0, 'No',
               null)                                     as p27_regreq_icsr_submission_responsibility,
        decode(child_char255_2, 1, 'Yes', 0, 'No',
               null)                                     as p27_regreq_local_timelines,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 74
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_3, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_3, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_no_local_interval,
        child_char255_30                                 as p27_regreq_no_local_interval_other,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 75
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_5, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_5, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_timeline,
        child_num_1                                      as p27_regreq_days,
        (
            select
                lv_charval1 as rmm_typetitle
            from
                gom_lv
            where
                    lv_refid = 76
                and lv_numval1 = child_num_4
        )                                                as p27_regreq_timeline_definition,
        child_char255_31                                 as p27_regreq_timeline_definition_other,
        (
            select
                lv_charval1 as rmm_typetitle
            from
                gom_lv
            where
                    lv_refid = 77
                and lv_numval1 = child_num_21
        )                                                as p27_regreq_days_definition,
        decode(master_workflow_complete, 1, 'Yes', 'No') as final_approved,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 in ( 201 )
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_14, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_14, '[^:]+', 1, level) is not null
                )
        )                                                as p27_regreq_internal_format,
        child_char255_17                                 p27_regreq_internal_format_other,
        terr.region_id                                   region_id,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = child_num_9
        )                                                as p27_regreq_non_valid,
        gm.revision                                      revision,
        child_date_1                                     p27_effective_date,
        child_char255_33                                 p27_other_specified,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = to_number(child_char255_11)
        )                                                p27_regreq_lack_of_eff,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 85
                and lv_numval1 = child_num_14
        )                                                p27_regreq_english_translation,
        child_char4000_2                                 p27_regreq_english,
        child_char4000_3                                 p27_regreq_notes,
        child_char255_1                                  p27_regreq_url,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = to_number(child_char255_36)
        )                                                as p27_regreq_include_placebo,
        child_date_2                                     p27_published_date
    from
        gom_process_child
        left join view_territories        terr on terr.territory_id = gom_process_child.child_num_18
        join view_gom_process_master gm on gm.master_id = child_id
                                           and child_current_revision = 1
    where
        page_id = 27;

