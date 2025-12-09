-- liquibase formatted sql
-- changeset HALO:1764329066886 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_70_reg_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_70_reg_requirements.sql:null:7a7769128abe1eaea68412799c8f04a6f04bb4c7:create

create or replace force editionable view halo.view_page_70_reg_requirements (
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
    p70_implemented,
    p70_regreq_impl_notes,
    p70_documents,
    p70_regreq_originallanguage,
    p70_regreq_english,
    p70_regreq_notes,
    p70_regreq_url,
    p70_effective_date,
    p70_published_date,
    p70_processes_covered,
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
        child_char255_4                                  as p70_implemented,
        child_char4000_9                                 as p70_regreq_impl_notes,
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
        )                                                as p70_documents,
        child_char4000_1                                 as p70_regreq_originallanguage,
        child_char4000_2                                 as p70_regreq_english,
        child_char4000_3                                 as p70_regreq_notes,
        child_char4000_5                                 as p70_regreq_url,
        child_date_1                                     p70_effective_date,
        child_date_2                                     p70_published_date,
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
        )                                                as p70_processes_covered,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 70;

