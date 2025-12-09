-- liquibase formatted sql
-- changeset HALO:1764329066746 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_69_dmc_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_69_dmc_requirements.sql:null:aa2c017c455b32231d5ef882b458c1e949e97fe7:create

create or replace force editionable view halo.view_page_69_dmc_requirements (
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
    p69_implemented,
    p69_regreq_impl_notes,
    p69_documents,
    p69_reqreq_dmc_reporting_required,
    p69_reqreq_dmc_clockstart,
    p69_reqreq_dmc_other,
    p69_regreq_originallanguage,
    p69_regreq_english,
    p69_regreq_notes,
    p69_regreq_url,
    p69_effective_date,
    p69_published_date,
    p69_processes_covered,
    p69_reqreq_dmc_submit_all,
    p69_reqreq_dmc_submit_all_days,
    p69_reqreq_dmc_submit_continue,
    p69_reqreq_dmc_submit_continue_days,
    p69_reqreq_dmc_submit_modify,
    p69_reqreq_dmc_submit_modify_days,
    p69_reqreq_dmc_submit_terminate,
    p69_reqreq_dmc_submit_terminate_days,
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
        child_char255_4                                  as p69_implemented,
        child_char4000_9                                 as p69_regreq_impl_notes,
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
        )                                                as p69_documents,
        decode(child_num_3, 1, 'Yes', 0, 'No',
               null)                                     as p69_reqreq_dmc_reporting_required,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 84
                and lv_numval1 = child_num_4
        )                                                as p69_reqreq_dmc_clockstart,
        child_char4000_8                                 as p69_reqreq_dmc_other,
        child_char4000_1                                 as p69_regreq_originallanguage,
        child_char4000_2                                 as p69_regreq_english,
        child_char4000_3                                 as p69_regreq_notes,
        child_char255_1                                  as p69_regreq_url,
        child_date_1                                     p69_effective_date,
        child_date_2                                     p69_published_date,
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
        )                                                as p69_processes_covered,
        decode(child_num_5, 1, 'Yes', '')                as p69_reqreq_dmc_submit_all,
        child_num_6                                      as p69_reqreq_dmc_submit_all_days,
        decode(child_num_7, 1, 'Yes', '')                as p69_reqreq_dmc_submit_continue,
        child_num_8                                      as p69_reqreq_dmc_submit_continue_days,
        decode(child_num_9, 1, 'Yes', '')                as p69_reqreq_dmc_submit_modify,
        child_num_10                                     as p69_reqreq_dmc_submit_modify_days,
        decode(child_num_11, 1, 'Yes', '')               as p69_reqreq_dmc_submit_terminate,
        child_num_12                                     as p69_reqreq_dmc_submit_terminate_days,
        gm.revision                                      revision
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 69;

