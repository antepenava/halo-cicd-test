-- liquibase formatted sql
-- changeset HALO:1764329072800 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_psur_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_psur_requirements.sql:null:bcf9d7a12752adde502d962c684660c4058277a2:create

create or replace force editionable view halo.view_psur_requirements (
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
    "Which sections or appendices need translation",
    "Estimated days for translation",
    "Agreements between HQ and affiliate",
    "Are PSURs required",
    "Is there a local guideline",
    "Guidance to be followed",
    "Other guidance",
    "Additional local content",
    "Other content",
    "Reporting language",
    "Are references required?",
    "How should references be submitted",
    "Other (references)",
    "Is the DIBD accepted for determining DLP of DSUR?",
    "Requirement for covering the period between IBD and local DLP",
    "Other requirements",
    "Submission date after DLP",
    "Other due date",
    "When are reports required?",
    "Other periodicity",
    "Regulators name for periodic report",
    "Final approved",
    master_orgentity_id,
    master_product_id,
    master_study_id,
    "Created by",
    "Current task"
) as
    select
        gm.master_id                                                                   as "Record ID",
        gm.master_title                                                                as "Title",
        gm.type                                                                        as "Record type",
        gm.orgentity                                                                   as "Organization",
        gm.product                                                                     as "Product",
        gm.territory                                                                   as "Territory",
        gm.study                                                                       as "Study",
        gm.process                                                                     as "Core process",
        gm.wf_name                                                                     as "Workflow",
        gm.dest_orgentity                                                              as "Destination",
        child_char4000_8                                                               as "Which sections or appendices need translation"
        ,
        child_char255_14                                                               as "Estimated days for translation",
        child_char4000_9                                                               as "Agreements between HQ and affiliate",
        gom_get_multi_val_lov(child_num_10, 'YESNO')                                   as "Are PSURs required",
        gom_get_multi_val_lov(child_num_1, 'YESNO')                                    as "Is there a local guideline",
        apex_item.text_from_lov(child_num_19, 'PSUR GUIDANCE ', null)                  as "Guidance to be followed",
        child_char255_8                                                                as "Other guidance",
        gom_get_multi_val_lov(child_char255_12, 'PSUR_CONTENT')                        as "Additional local content",
        child_char255_13                                                               as "Other content",
        apex_item.text_from_lov(child_num_12, 'REPORTING_LANGUAGE_NO_NARRATIVE', null) as "Reporting language",
        gom_get_multi_val_lov(child_num_14, 'YESNO')                                   as "Are references required?",
        apex_item.text_from_lov(child_num_15, 'DSUR_REFERENCES', null)                 as "How should references be submitted",
        child_char255_6                                                                as "Other (references)",
        gom_get_multi_val_lov(child_num_21, 'YESNO')                                   as "Is the DIBD accepted for determining DLP of DSUR?"
        ,
        gom_get_multi_val_lov(child_num_16, 'PSUR_IDB_DLP_GAP_REQUIREMENTS')           as "Requirement for covering the period between IBD and local DLP"
        ,
        child_char4000_5                                                               as "Other requirements",
        apex_item.text_from_lov(child_num_17, 'PERIODIC SUBMISSION DUE DATE', null)    as "Submission date after DLP",
        child_char4000_7                                                               as "Other due date",
        apex_item.text_from_lov(child_num_25, 'PSUR PERIODICITY', null)                as "When are reports required?",
        child_char4000_4                                                               as "Other periodicity",
        child_char255_11                                                               as "Regulators name for periodic report",
        decode(master_workflow_complete, 1, 'Yes', 'No')                               as "Final approved",
        gm.master_orgentity_id,
        gm.master_product_id,
        gm.master_study_id,
        gm.creator                                                                     "Created by",
        gm.current_task_name                                                           "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 79;

