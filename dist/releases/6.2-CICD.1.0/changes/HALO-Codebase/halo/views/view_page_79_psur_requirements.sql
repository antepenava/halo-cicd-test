-- liquibase formatted sql
-- changeset HALO:1764329067977 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_79_psur_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_79_psur_requirements.sql:null:a77c63c0637fb19a9fdd59147fbebe28c248b5b7:create

create or replace force editionable view halo.view_page_79_psur_requirements (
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
    p79_implemented,
    p79_implemented_translation_sections,
    p79_implemented_translation_sections_estimate,
    p79_regreq_impl_notes,
    p79_documents,
    p79_regreq_p_s_u_r_rep_required,
    p79_regreq_psur_local_content,
    p79_regreq_psur_guidance,
    p79_regreq_psur_guidance_other,
    p79_regreq_psur_content,
    p79_regreq_psur_content_other,
    p79_regreq_psur_language,
    p79_regreq_psur_references,
    p79_regreq_psur_references_lov,
    p79_regreq_psur_references_other,
    p79_regreq_psur_ibd,
    p79_regreq_psur_ibd_requirements,
    p79_regreq_psur_ibd_requirements_other,
    p79_regreq_psur_submissionduedate,
    p79_regreq_psur_submissionduedate_other,
    p79_regreq_psur_periodicity,
    p79_regreq_psur_periodicity_other,
    p79_regreq_psur_name,
    p79_regreq_originallanguage,
    p79_regreq_english,
    p79_regreq_notes,
    p79_regreq_url,
    p79_effective_date,
    p79_published_date,
    p79_processes_covered,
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
        child_char255_4                                  as p79_implemented,
        child_char4000_8                                 as p79_implemented_translation_sections,
        child_char255_14                                 as p79_implemented_translation_sections_estimate,
        child_char4000_9                                 as p79_regreq_impl_notes,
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
        )                                                as p79_documents,
        decode(child_num_10, 1, 'Yes', 0, 'No',
               null)                                     as p79_regreq_p_s_u_r_rep_required,
        decode(child_num_1, 1, 'Yes', 0, 'No',
               null)                                     as p79_regreq_psur_local_content,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 33
                and lv_numval1 = child_num_19
        )                                                as p79_regreq_psur_guidance,
        child_char255_8                                  as p79_regreq_psur_guidance_other,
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
                        regexp_substr(child_char255_12, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_12, '[^:]+', 1, level) is not null
                )
        )                                                as p79_regreq_psur_content,
        child_char255_13                                 as p79_regreq_psur_content_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 55
                and lv_numval1 = child_num_12
        )                                                as p79_regreq_psur_language,
        decode(child_num_14, 1, 'Yes', 0, 'No',
               0)                                        as p79_regreq_psur_references,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 59
                and lv_numval1 = child_num_15
        )                                                as p79_regreq_psur_references_lov,
        child_char255_6                                  as p79_regreq_psur_references_other,
        decode(child_num_21, 1, 'Yes', 0, 'No',
               0)                                        as p79_regreq_psur_ibd,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 61
                and lv_numval1 = child_num_16
        )                                                as p79_regreq_psur_ibd_requirements,
        child_char4000_5                                 as p79_regreq_psur_ibd_requirements_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 34
                and lv_numval1 = child_num_17
        )                                                as p79_regreq_psur_submissionduedate,
        child_char4000_7                                 as p79_regreq_psur_submissionduedate_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 36
                and lv_numval1 = child_num_25
        )                                                as p79_regreq_psur_periodicity,
        child_char4000_4                                 as p79_regreq_psur_periodicity_other,
        child_char255_11                                 as p79_regreq_psur_name,
        child_char4000_1                                 as p79_regreq_originallanguage,
        child_char4000_2                                 as p79_regreq_english,
        child_char4000_3                                 as p79_regreq_notes,
        child_char255_1                                  as p79_regreq_url,
        child_date_1                                     p79_effective_date,
        child_date_2                                     p79_published_date,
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
        )                                                as p79_processes_covered,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 79;

