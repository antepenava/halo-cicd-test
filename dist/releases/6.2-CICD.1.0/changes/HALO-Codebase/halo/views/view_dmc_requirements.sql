-- liquibase formatted sql
-- changeset HALO:1764329048574 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_dmc_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_dmc_requirements.sql:null:ab051c37b48eae9629c37c935f215a03daf06a9a:create

create or replace force editionable view halo.view_dmc_requirements (
    "Record ID",
    "Title",
    "Record type",
    "Organization",
    "Product",
    "Territory",
    "Study",
    "Core process",
    "Workflow",
    "Destination",
    "Implemented",
    "Agreements between affiliate and HQ",
    "QMS documents in implementation scope",
    "Are DMC recommandations required",
    "Clock start",
    "Which recommendations should be submitted to your local HA/EC?",
    "All",
    "Timeline (all)",
    "Continue",
    "Timeline (continue)",
    "Modify",
    "Timeline (modify)",
    "Terminate",
    "Timeline (terminate)",
    "Final approved",
    master_orgentity_id,
    master_product_id,
    master_study_id,
    "Created by",
    "Current task"
) as
    select
        gm.master_id                                     as "Record ID",
        gm.master_title                                  as "Title",
        gm.type                                          as "Record type",
        gm.orgentity                                     as "Organization",
        gm.product                                       as "Product",
        gm.territory                                     as "Territory",
        gm.study                                         as "Study",
        gm.process                                       as "Core process",
        gm.wf_name                                       as "Workflow",
        gm.dest_orgentity                                as "Destination",
        child_char255_4                                  as "Implemented",
        child_char4000_9                                 as "Agreements between affiliate and HQ",
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                master_id in (
                    select
                        regexp_substr(child_char4000_10, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_10, '[^:]+', 1, level) is not null
                )
        )                                                as "QMS documents in implementation scope",
        decode(child_num_3, 1, 'Yes', 2, 'No',
               null)                                     as "Are DMC recommandations required",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 84
                and lv_numval1 = child_num_4
        )                                                as "Clock start",
        child_char4000_8                                 as "Which recommendations should be submitted to your local HA/EC?",
        decode(child_num_5, 1, 'Yes', '')                as "All",
        child_num_6                                      as "Timeline (all)",
        decode(child_num_7, 1, 'Yes', '')                as "Continue",
        child_num_8                                      as "Timeline (continue)",
        decode(child_num_9, 1, 'Yes', '')                as "Modify",
        child_num_10                                     as "Timeline (modify)",
        decode(child_num_11, 1, 'Yes', '')               as "Terminate",
        child_num_12                                     as "Timeline (terminate)",
        decode(master_workflow_complete, 1, 'Yes', 'No') as "Final approved",
        gm.master_orgentity_id,
        gm.master_product_id,
        gm.master_study_id,
        gm.creator                                       "Created by",
        gm.current_task_name                             "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 69;

