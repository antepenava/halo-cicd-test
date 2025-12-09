-- liquibase formatted sql
-- changeset HALO:1764329068448 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_98_periodic_device_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_98_periodic_device_requirements.sql:null:15059f6ee43a0c70963cc831343a0a98ef24ae77:create

create or replace force editionable view halo.view_page_98_periodic_device_requirements (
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
    p98_implemented,
    p98_regreq_impl_notes,
    p98_documents,
    p98_prmd_required,
    p98_regreq_originallanguage,
    p98_regreq_english,
    p98_regreq_notes,
    p98_regreq_url,
    p98_effective_date,
    p98_published_date,
    p98_processes_covered,
    p98_prmd_clinical,
    p98_prmd_clinical_format,
    p98_prmd_clinical_frequency,
    p98_prmd_clinical_frequency_other,
    p98_prmd_marketed,
    p98_prmd_marketed_format,
    p98_prmd_marketed_format_other,
    p98_prmd_marketed_frequency,
    p98_prmd_marketed_frequency_other,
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
        child_char255_4                                  as p98_implemented,
        child_char4000_9                                 as p98_regreq_impl_notes,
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
        )                                                as p98_documents,
        decode(child_num_3, 1, 'Yes', 0, 'No',
               null)                                     as p98_prmd_required,
        child_char4000_1                                 as p98_regreq_originallanguage,
        child_char4000_2                                 as p98_regreq_english,
        child_char4000_3                                 as p98_regreq_notes,
        child_char255_1                                  as p98_regreq_url,
        child_date_1                                     as p98_effective_date,
        child_date_2                                     as p98_published_date,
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
        )                                                as p98_processes_covered,
        decode(child_num_1, 1, 'Yes', '')                as p98_prmd_clinical,
        child_char4000_4                                 as p98_prmd_clinical_format,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 91
                and lv_numval1 = child_num_4
        )                                                as p98_prmd_clinical_frequency,
        child_char4000_7                                 as p98_prmd_clinical_frequency_other,
        decode(child_num_2, 1, 'Yes', '')                as p98_prmd_marketed,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 93
                and lv_numval1 = child_num_6
        )                                                as p98_prmd_marketed_format,
        child_char4000_8                                 as p98_prmd_marketed_format_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 91
                and lv_numval1 = child_num_5
        )                                                as p98_prmd_marketed_frequency,
        child_char4000_5                                 as p98_prmd_marketed_frequency_other,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 98;

