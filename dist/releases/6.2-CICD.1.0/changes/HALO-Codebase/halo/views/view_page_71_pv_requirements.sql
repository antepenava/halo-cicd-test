-- liquibase formatted sql
-- changeset HALO:1764329067070 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_71_pv_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_71_pv_requirements.sql:null:ca42aaab33fa18932da7a6d2824b460bcdf390e9:create

create or replace force editionable view halo.view_page_71_pv_requirements (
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
    p71_implemented,
    p71_regreq_impl_notes,
    p71_documents,
    p71_regreq_pvsystem,
    p71_regreq_pvsystem_legislation,
    p71_regreq_psmfrequired,
    p71_regreq_psmf_covered_by,
    p71_regreq_psmfname,
    p71_regreq_originallanguage,
    p71_regreq_english,
    p71_regreq_notes,
    p71_regreq_url,
    p71_effective_date,
    p72_published_date,
    p71_processes_covered,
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
        child_char255_4                                  as p71_implemented,
        child_char4000_9                                 as p71_regreq_impl_notes,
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
        )                                                as p71_documents,
        decode(child_num_2, 1, 'Yes', 0, 'No',
               null)                                     as p71_regreq_pvsystem,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 86
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_3, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_3, '[^:]+', 1, level) is not null
                )
        )                                                as p71_regreq_pvsystem_legislation,
        decode(child_num_3, 1, 'Yes', 0, 'No',
               null)                                     as p71_regreq_psmfrequired,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 87
                and lv_numval1 in (
                    select
                        regexp_substr(child_char255_2, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char255_2, '[^:]+', 1, level) is not null
                )
        )                                                p71_regreq_psmf_covered_by,
        child_char255_5                                  as p71_regreq_psmfname,
        child_char4000_1                                 as p71_regreq_originallanguage,
        child_char4000_2                                 as p71_regreq_english,
        child_char4000_3                                 as p71_regreq_notes,
        child_char255_1                                  as p71_regreq_url,
        child_date_1                                     p71_effective_date,
        child_date_2                                     p71_published_date,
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
        )                                                p71_processes_covered,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 71;

