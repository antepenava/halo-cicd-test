-- liquibase formatted sql
-- changeset HALO:1764329073818 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_rmp_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_rmp_requirements.sql:null:06287950a2df3ca9495ebc6e4943ec84818503f7:create

create or replace force editionable view halo.view_rmp_requirements (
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
    "Specify time for translation",
    "Agreements between affiliate and HQ",
    "1. Are RMPs required?",
    "2. When are RMPs required?",
    "Other periodicity",
    "3. Is there a local guideline?",
    "Guidance to be followed",
    "Other guidance",
    "4. Is local content required?",
    "Additional local content in Annex",
    "Other local content (please specify)",
    "5. Are references required?",
    "How should they be submitted?",
    "Other submission",
    "What should be submitted?",
    "6. Are core risk management activities implemented locally?",
    "Core risk management activities specified",
    "7. Reporting language",
    "8. Are RMPs required during development?",
    "When is a development Risk management Plan required?",
    "Format of the development risk management plan",
    "Final approved",
    master_orgentity_id,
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
        child_char4000_8                                                               as "Which sections or appendicies need translation?"
        ,
        child_char255_14                                                               as "Specify time for translation",
        child_char4000_9                                                               as "Agreements between affiliate and HQ",
        gom_get_multi_val_lov(child_num_10, 'YESNO')                                   as "1. Are RMPs required?",
        gom_get_multi_val_lov(child_char255_23, 'RMP_REQUIREMENT_CRITERIA')            as "2. When are RMPs required?",
        child_char255_2                                                                as "Other periodicity",
        gom_get_multi_val_lov(child_num_12, 'YESNO')                                   as "3. Is there a local guideline?",
        apex_item.text_from_lov(child_num_20, 'PSUR GUIDANCE ', null)                  as "Guidance to be followed",
        child_char255_6                                                                as "Other guidance",
        gom_get_multi_val_lov(child_num_1, 'YESNO')                                    as "4. Is local content required?",
        gom_get_multi_val_lov(child_char255_24, 'RMP_LOCAL_CONTENT_REQUIREMENTS')      as "Additional local content in Annex",
        child_char255_3                                                                as "Other local content (please specify)",
        gom_get_multi_val_lov(child_num_14, 'YESNO')                                   as "5. Are references required?",
        gom_get_multi_val_lov(child_num_15, 'DSUR_REFERENCES')                         as "How should they be submitted?",
        child_char255_5                                                                as "Other submission",
        gom_get_multi_val_lov(child_num_30, 'RMP_REFERENCES_WHAT')                     as "What should be submitted?",
        gom_get_multi_val_lov(child_num_16, 'YESNO')                                   as "6. Are core risk management activities implemented locally?"
        ,
        gom_get_multi_val_lov(child_num_17, 'RMP_CORE_RMA_REQUIREMENTS')               as "Core risk management activities specified"
        ,
        apex_item.text_from_lov(child_num_21, 'REPORTING_LANGUAGE_NO_NARRATIVE', null) as "7. Reporting language",
        gom_get_multi_val_lov(child_num_11, 'YESNO')                                   as "8. Are RMPs required during development?",
        child_char255_20                                                               as "When is a development Risk management Plan required?"
        ,
        child_char255_21                                                               as "Format of the development risk management plan"
        ,
        decode(master_workflow_complete, 1, 'Yes', 'No')                               as "Final approved",
        gm.master_orgentity_id                                                         master_orgentity_id,
        gm.creator                                                                     "Created by",
        gm.current_task_name                                                           "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 68;

