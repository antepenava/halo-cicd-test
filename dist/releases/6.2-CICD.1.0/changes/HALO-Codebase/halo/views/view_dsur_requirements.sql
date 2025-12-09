-- liquibase formatted sql
-- changeset HALO:1764329049637 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_dsur_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_dsur_requirements.sql:null:ef1fa4fcb46daa6d3d40ade68b61f1d54ddb7ab5:create

create or replace force editionable view halo.view_dsur_requirements (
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
    "Which sections or appendicies need translation?",
    "Estimated time for translation",
    "Agreements between HQ and affiliate",
    "Are DSURs required?",
    "Is there a local guideline?",
    "Guidance to be followed",
    "Other guidance",
    "Are there additional local requirements?",
    "Same data lock point as DSUR?",
    "Other DSUR content",
    "Please specify requirements for local assessment",
    "Local template?",
    "Please specify local template requirements",
    "Reporting language",
    "Are references required?",
    "How should references be submitted?",
    "Other formats",
    "Is the DIBD accepted for determining DLP of DSUR?",
    "Requirement for covering the period between IBD and local DLP",
    "Other requirements",
    "Timeline between DLP and submission date",
    "Other due date",
    "When are DSURs required?",
    "Regulators name for periodic report",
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
        child_char4000_7                                 as "Which sections or appendicies need translation?",
        child_char255_14                                 as "Estimated time for translation",
        child_char4000_9                                 as "Agreements between HQ and affiliate",
        decode(child_num_10, 1, 'Yes', 2, 'No',
               null)                                     as "Are DSURs required?",
        decode(child_num_11, 1, 'Yes', 2, 'No',
               null)                                     as "Is there a local guideline?",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 33
                and lv_numval1 = child_num_19
        )                                                as "Guidance to be followed",
        child_char255_9                                  as "Other guidance",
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
        )                                                as "Are there additional local requirements?",
        decode(child_num_1, 1, 'Yes', 2, 'No',
               null)                                     as "Same data lock point as DSUR?",
        child_char255_6                                  as "Other DSUR content",
        child_char255_3                                  as "Please specify requirements for local assessment",
        decode(child_num_2, 1, 'Yes', 2, 'No',
               null)                                     as "Local template?",
        child_char255_2                                  as "Please specify local template requirements",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_numval1 = child_num_12
                and lv_refid = 55
        )                                                as "Reporting language",
        decode(child_num_14, 1, 'Yes', 2, 'No',
               null)                                     as "Are references required?",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 59
                and lv_numval1 = child_num_15
        )                                                as "How should references be submitted?",
        child_char255_7                                  as "Other formats",
        decode(child_num_16, 1, 'Yes', 2, 'No',
               null)                                     as "Is the DIBD accepted for determining DLP of DSUR?",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 61
                and lv_numval1 = child_num_25
        )                                                as "Requirement for covering the period between IBD and local DLP",
        child_char255_12                                 as "Other requirements",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 34
                and lv_numval1 = child_num_17
        )                                                as "Timeline between DLP and submission date",
        child_char255_8                                  as "Other due date",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 88
                and lv_numval1 = child_num_30
        )                                                as "When are DSURs required?",
        child_char255_11                                 as "Regulators name for periodic report",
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
        and page_id = 75;

