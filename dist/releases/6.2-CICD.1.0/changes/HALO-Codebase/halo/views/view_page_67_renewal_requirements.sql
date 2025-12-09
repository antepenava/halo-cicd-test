-- liquibase formatted sql
-- changeset HALO:1764329066362 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_67_renewal_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_67_renewal_requirements.sql:null:adfe639b251ffefe2376d1712f04de98979b0c5d:create

create or replace force editionable view halo.view_page_67_renewal_requirements (
    master_id,
    master_title,
    type,
    type_id,
    organization,
    orgentity_id,
    product,
    territory,
    study,
    process,
    workflow,
    wf_id,
    destination,
    master_orgentity_dest_id,
    final_approved,
    p67_implemented,
    p67_implemented_translation_sections,
    p67_implemented_translation_sections_estimate,
    p67_regreq_impl_notes,
    p67_documents,
    p67_regreq_r_e_n_e_w_a_l_rep_required,
    p67_regreq_renewal_cycle,
    p67_regreq_renewal_rmp_required,
    p67_regreq_renewal_format,
    p67_regreq_renewal_format_other,
    p67_regreq_renewal_briding_report,
    p67_regreq_renewal_content,
    p67_regreq_renewal_other_reports,
    p67_regreq_renewal_dlp,
    p67_regreq_renewal_deadline,
    p67_regreq_renewal_deadline_other,
    p67_regreq_renewal_language,
    p67_regreq_originallanguage,
    p67_regreq_english,
    p67_regreq_notes,
    p67_regreq_url,
    p67_effective_date,
    p67_published_date,
    p67_processes_covered,
    revision,
    p67_regreq_renewal_dlp_other
) as
    select
        gm.master_id                                     as master_id,
        gm.master_title                                  as master_title,
        gm.type                                          as type,
        gm.master_type                                   type_id,
        gm.orgentity                                     as organization,
        gm.master_orgentity_id                           orgentity_id,
        gm.product                                       as product,
        gm.territory                                     as territory,
        gm.study                                         as study,
        gm.process                                       as process,
        gm.wf_name                                       as workflow,
        gm.master_wf_id                                  as wf_id,
        gm.dest_orgentity                                as destination,
        gm.master_orgentity_dest_id                      as master_orgentity_dest_id,
        decode(master_workflow_complete, 1, 'Yes', 'No') as final_approved,
        child_char255_4                                  as p67_implemented,
        child_char4000_7                                 as p67_implemented_translation_sections,
        child_char255_14                                 as p67_implemented_translation_sections_estimate,
        child_char4000_9                                 as p67_regreq_impl_notes,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    master_wf_id = 623
                and master_id in (
                    select
                        regexp_substr(child_char4000_10, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_10, '[^:]+', 1, level) is not null
                )
        )                                                as p67_documents,
        decode(child_num_10, 1, 'Yes', 0, 'No',
               null)                                     as p67_regreq_r_e_n_e_w_a_l_rep_required,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 82
                and lv_numval1 = child_char255_21
        )                                                as p67_regreq_renewal_cycle,
        decode(child_num_11, 1, 'Yes', 0, 'No',
               null)                                     as p67_regreq_renewal_rmp_required,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 62
                and lv_numval1 = child_num_12
        )                                                as p67_regreq_renewal_format,
        child_char255_20                                 as p67_regreq_renewal_format_other,
        decode(child_num_13, 1, 'Yes', 0, 'No',
               null)                                     as p67_regreq_renewal_briding_report,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 60
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_10, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_10, '[^:]+', 1, level) is not null
                )
        )                                                as p67_regreq_renewal_content,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 63
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_11, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_11, '[^:]+', 1, level) is not null
                )
        )                                                as p67_regreq_renewal_other_reports,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 34
                and lv_numval1 = child_num_15
        )                                                as p67_regreq_renewal_dlp,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 64
                and lv_numval1 = child_num_16
        )                                                as p67_regreq_renewal_deadline,
        child_char255_16                                 as p67_regreq_renewal_deadline_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 55
                and lv_numval1 = child_num_25
        )                                                as p67_regreq_renewal_language,
        child_char4000_1                                 as p67_regreq_originallanguage,
        child_char4000_2                                 as p67_regreq_english,
        child_char4000_3                                 as p67_regreq_notes,
        child_char255_1                                  as p67_regreq_url,
        child_date_1                                     p67_effective_date,
        child_date_2                                     p67_published_date,
        (
            select
                listagg(wf_name, '; ') within group(
                order by
                    1 asc
                )
            from
                view_regulatory_intelligence_workflows
            where
                wf_id in (
                    select
                        regexp_substr(child_char4000_6, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_6, '[^:]+', 1, level) is not null
                )
        )                                                as p67_processes_covered,
        gm.revision,
        child_char255_13                                 p67_regreq_renewal_dlp_other
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and page_id = 67;

