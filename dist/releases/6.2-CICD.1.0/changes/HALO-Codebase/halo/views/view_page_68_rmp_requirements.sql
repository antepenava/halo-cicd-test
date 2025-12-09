-- liquibase formatted sql
-- changeset HALO:1764329066575 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_68_rmp_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_68_rmp_requirements.sql:null:4551db34d33dcc7eb8a0425102fe7124fe5fab30:create

create or replace force editionable view halo.view_page_68_rmp_requirements (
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
    p68_implemented,
    p68_implemented_translation_sections,
    p68_implemented_translation_sections_estimate,
    p68_regreq_impl_notes,
    p68_regreq_r_m_p_required,
    p68_regreq_rmp_when,
    p68_regreq_rmp_when_other,
    p68_regreq_rmp_local_guideline,
    p68_regreq_rmp_guidance,
    p68_regreq_rmp_guidance_other,
    p68_regreq_local_content_required,
    p68_regreq_rmp_local_content_req,
    p68_regreq_rmp_local_content_other,
    p68_regreq_rmp_references,
    p68_regreq_rmp_references_lov,
    p68_regreq_rmp_references_other,
    p68_regreq_rmp_references_what,
    p68_regreq_rmp_core_rma_locally,
    p68_regreq_rmp_core_rma_locally_details,
    p68_regreq_rmp_language,
    p68_regreq_rmp_d_required,
    p68_regreq_rmp_d_when,
    p68_regreq_rmp_d_format,
    p68_regreq_originallanguage,
    p68_regreq_english,
    p68_regreq_notes,
    p68_regreq_url,
    p68_effective_date,
    p68_published_date,
    p68_processes_covered,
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
        child_char255_4                                  as p68_implemented,
        child_char4000_8                                 as p68_implemented_translation_sections,
        child_char255_14                                 as p68_implemented_translation_sections_estimate,
        child_char4000_9                                 as p68_regreq_impl_notes,
        decode(child_num_10, 1, 'Yes', 0, 'No',
               null)                                     as p68_regreq_r_m_p_required,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 65
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_23, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_23, '[^:]+', 1, level) is not null
                )
        )                                                as p68_regreq_rmp_when,
        child_char255_2                                  as p68_regreq_rmp_when_other,
        decode(child_num_12, 1, 'Yes', 0, 'No',
               null)                                     as p68_regreq_rmp_local_guideline,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 33
                and lv_numval1 = child_num_20
        )                                                as p68_regreq_rmp_guidance,
        child_char255_6                                  as p68_regreq_rmp_guidance_other,
        decode(child_num_1, 1, 'Yes', 0, 'No',
               null)                                     as p68_regreq_local_content_required,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 66
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_24, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_24, '[^:]+', 1, level) is not null
                )
        )                                                as p68_regreq_rmp_local_content_req,
        child_char255_3                                  as p68_regreq_rmp_local_content_other,
        decode(child_num_14, 1, 'Yes', 0, 'No',
               null)                                     as p68_regreq_rmp_references,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 59
                and lv_numval1 = child_num_15
        )                                                as p68_regreq_rmp_references_lov,
        child_char255_5                                  as p68_regreq_rmp_references_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 71
                and lv_numval1 = child_num_30
        )                                                as p68_regreq_rmp_references_what,
        decode(child_num_16, 1, 'Yes', 0, 'No',
               null)                                     as p68_regreq_rmp_core_rma_locally,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 67
                and lv_numval1 = child_num_17
        )                                                as p68_regreq_rmp_core_rma_locally_details,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 55
                and lv_numval1 = child_num_21
        )                                                as p68_regreq_rmp_language,
        decode(child_num_11, 1, 'Yes', 0, 'No',
               null)                                     as p68_regreq_rmp_d_required,
        child_char255_20                                 as p68_regreq_rmp_d_when,
        child_char255_21                                 as p68_regreq_rmp_d_format,
        child_char4000_1                                 as p68_regreq_originallanguage,
        child_char4000_2                                 as p68_regreq_english,
        child_char4000_3                                 as p68_regreq_notes,
        child_char255_1                                  as p68_regreq_url,
        child_date_1                                     as p68_effective_date,
        child_date_2                                     as p68_published_date,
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
        )                                                as p68_processes_covered,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 68;

