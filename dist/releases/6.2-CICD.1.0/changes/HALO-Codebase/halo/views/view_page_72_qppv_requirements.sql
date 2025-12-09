-- liquibase formatted sql
-- changeset HALO:1764329067220 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_72_qppv_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_72_qppv_requirements.sql:null:ce661980125a42c6185028f6a4c5a5bf9155ffac:create

create or replace force editionable view halo.view_page_72_qppv_requirements (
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
    p72_implemented,
    p72_regreq_impl_notes,
    p72_documents,
    p72_regreq_qppv,
    p72_regreq_qppvlocation,
    p72_regreq_originallanguage,
    p72_regreq_english,
    p72_regreq_notes,
    p72_regreq_url,
    p72_effective_date,
    p72_published_date,
    p72_processes_covered,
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
        child_char255_4                                  as p72_implemented,
        child_char4000_9                                 as p72_regreq_impl_notes,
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
        )                                                as p72_documents,
        decode(child_num_17, 1, 'Yes', 0, 'No',
               null)                                     as p72_regreq_qppv,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 29
                and lv_numval1 = child_num_19
        )                                                as p72_regreq_qppvlocation,
        child_char4000_1                                 as p72_regreq_originallanguage,
        child_char4000_2                                 as p72_regreq_english,
        child_char4000_3                                 as p72_regreq_notes,
        child_char4000_5                                 as p72_regreq_url,
        child_date_1                                     as p72_effective_date,
        child_date_2                                     as p72_published_date,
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
        )                                                as p72_processes_covered,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 72;

