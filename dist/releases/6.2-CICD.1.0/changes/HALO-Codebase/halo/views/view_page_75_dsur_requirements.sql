-- liquibase formatted sql
-- changeset HALO:1764329067484 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_75_dsur_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_75_dsur_requirements.sql:null:9afb349064eb606a64151fb6d969ebe78ddd6c41:create

create or replace force editionable view halo.view_page_75_dsur_requirements (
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
    p75_implemented,
    p75_implemented_translation_sections,
    p75_implemented_translation_sections_estimate,
    p75_regreq_impl_notes,
    p75_documents,
    p75_regreq_d_s_u_r_rep_required,
    p75_regreq_local_guideline,
    p75_regreq_dsur_guidance,
    p75_regreq_dsur_guidance_other,
    p75_regreq_dsur_content,
    p75_regreq_dsur_dlp,
    p75_regreq_dsur_content_other,
    p75_regreq_dsur_local_assessment_specified,
    p75_regreq_dsur_local_template,
    p75_regreq_dsur_local_template_specify,
    p75_regreq_dsur_language,
    p75_regreq_dsur_references,
    p75_regreq_dsur_references_lov,
    p75_regreq_dsur_references_other,
    p75_regreq_dsur_ibd,
    p75_regreq_dsur_ibd_requirements,
    p75_regreq_dsur_ibd_other,
    p75_regreq_dsur_submissionduedate,
    p75_regreq_dsur_submissionduedate_other,
    p75_regreq_dsur_periodicity,
    p75_regreq_dsur_name,
    p75_regreq_originallanguage,
    p75_regreq_english,
    p75_regreq_notes,
    p75_regreq_url,
    p75_effective_date,
    p75_published_date,
    p75_processes_covered,
    revision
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
        child_char255_4                                  as p75_implemented,
        child_char4000_7                                 as p75_implemented_translation_sections,
        child_char255_14                                 as p75_implemented_translation_sections_estimate,
        child_char4000_9                                 as p75_regreq_impl_notes,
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
        )                                                as p75_documents,
        decode(child_num_10, 1, 'Yes', 0, 'No',
               null)                                     as p75_regreq_d_s_u_r_rep_required,
        decode(child_num_11, 1, 'Yes', 0, 'No',
               null)                                     as p75_regreq_local_guideline,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 33
                and lv_numval1 = child_num_19
        )                                                as p75_regreq_dsur_guidance,
        child_char255_9                                  as p75_regreq_dsur_guidance_other,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 58
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_10, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_10, '[^:]+', 1, level) is not null
                )
        )                                                as p75_regreq_dsur_content,
        decode(child_num_1, 1, 'Yes', 2, 'No',
               null)                                     as p75_regreq_dsur_dlp,
        child_char255_6                                  as p75_regreq_dsur_content_other,
        child_char255_3                                  as p75_regreq_dsur_local_assessment_specified,
        decode(child_num_2, 1, 'Yes', 0, 'No',
               null)                                     as p75_regreq_dsur_local_template,
        child_char255_2                                  as p75_regreq_dsur_local_template_specify,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_numval1 = child_num_12
                and lv_refid = 55
        )                                                as p75_regreq_dsur_language,
        decode(child_num_14, 1, 'Yes', 0, 'No',
               null)                                     as p75_regreq_dsur_references,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 59
                and lv_numval1 = child_num_15
        )                                                as p75_regreq_dsur_references_lov,
        child_char255_7                                  as p75_regreq_dsur_references_other,
        decode(child_num_16, 1, 'Yes', 0, 'No',
               null)                                     as p75_regreq_dsur_ibd,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 61
                and lv_numval1 = child_num_25
        )                                                as p75_regreq_dsur_ibd_requirements,
        child_char255_12                                 as p75_regreq_dsur_ibd_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 34
                and lv_numval1 = child_num_17
        )                                                as p75_regreq_dsur_submissionduedate,
        child_char255_8                                  as p75_regreq_dsur_submissionduedate_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 88
                and lv_numval1 = child_num_30
        )                                                as p75_regreq_dsur_periodicity,
        child_char255_11                                 as p75_regreq_dsur_name,
        child_char4000_1                                 as p75_regreq_originallanguage,
        child_char4000_2                                 as p75_regreq_english,
        child_char4000_3                                 as p75_regreq_notes,
        child_char255_1                                  as p75_regreq_url,
        child_date_1                                     as p75_effective_date,
        child_date_2                                     as p75_published_date,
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
        )                                                as p75_processes_covered,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 75;

