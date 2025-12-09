-- liquibase formatted sql
-- changeset HALO:1764329073377 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_renewal_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_renewal_requirements.sql:null:8b3dd711817e0b5fd6cbebc47e62baf6a6e47af9:create

create or replace force editionable view halo.view_renewal_requirements (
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
    "Which sections or appendices need translation?",
    "Estimated days for translation",
    "Agreements between HQ and affiliate",
    "Are specific safety documents required for renewals?",
    "Renewal cycle",
    "Is an addendum to clinical overview or PBRER required?",
    "Document format",
    "Other format",
    "Is bridging report required?",
    "Is local content required?",
    "Other safety documents required?",
    "What is the time between DLP and submission date?",
    "Other submission due date",
    "Last date for submission",
    "Other deadline",
    "Reporting language",
    "Final approved",
    master_orgentity_id,
    master_product_id,
    master_study_id,
    "Created by",
    "Current task"
) as
    select
        gm.master_id                                                                           as "Record ID",
        gm.master_title                                                                        as "Title",
        gm.type                                                                                as "Record type",
        gm.orgentity                                                                           as "Organization",
        gm.product                                                                             as "Product",
        gm.territory                                                                           as "Territory",
        gm.study                                                                               as "Study",
        gm.process                                                                             as "Core process",
        gm.wf_name                                                                             as "Workflow",
        gm.dest_orgentity                                                                      as "Destination",
        child_char4000_7                                                                       as "Which sections or appendices need translation?"
        ,
        child_char255_14                                                                       as "Estimated days for translation",
        child_char4000_9                                                                       as "Agreements between HQ and affiliate"
        ,
        gom_get_multi_val_lov(child_num_10, 'YESNO')                                           as "Are specific safety documents required for renewals?"
        ,
        apex_item.text_from_lov(child_char255_21, 'RENEWAL_CYCLE', null)                       as "Renewal cycle",
        gom_get_multi_val_lov(child_num_11, 'YESNO')                                           as "Is an addendum to clinical overview or PBRER required?"
        ,
        gom_get_multi_val_lov(child_num_12, 'RENEWAL_DOCUMENT_FORMAT')                         as "Document format",
        child_char255_20                                                                       as "Other format",
        gom_get_multi_val_lov(child_num_13, 'YESNO')                                           as "Is bridging report required?",
        gom_get_multi_val_lov(child_char255_10, 'PSUR_CONTENT')                                as "Is local content required?",
        gom_get_multi_val_lov(child_char255_11, 'SAFETY_DOCUMENT_TYPES')                       as "Other safety documents required?",
        apex_item.text_from_lov(child_num_15, 'PERIODIC SUBMISSION DUE DATE - RENEWALS', null) as "What is the time between DLP and submission date?"
        ,
        child_char255_13                                                                       as "Other submission due date",
        apex_item.text_from_lov(child_num_16, 'RENEWAL_DOCUMENT_SUBMISSION_DEADLINES', null)   as "Last date for submission",
        child_char255_16                                                                       as "Other deadline",
        apex_item.text_from_lov(child_num_25, 'REPORTING_LANGUAGE_NO_NARRATIVE', null)         as "Reporting language",
        decode(master_workflow_complete, 1, 'Yes', 'No')                                       as "Final approved",
        gm.master_orgentity_id,
        gm.master_product_id,
        gm.master_study_id,
        gm.creator                                                                             "Created by",
        gm.current_task_name                                                                   "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 67;

