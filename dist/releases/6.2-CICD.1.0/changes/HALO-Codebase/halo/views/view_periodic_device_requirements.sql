-- liquibase formatted sql
-- changeset HALO:1764329069589 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_periodic_device_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_periodic_device_requirements.sql:null:b282d41caad11d4c584d1392c9d83c40cef1e5c4:create

create or replace force editionable view halo.view_periodic_device_requirements (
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
    "Agreements between affiliate and HQ",
    "Is reporting of periodic reports for medical devices required?",
    "Devices under investigation",
    "Format (Clinical)",
    "Frequency (Clinical)",
    "Other frequency - Clinical (Please specify)",
    "Marketed Devices",
    "Format (Marketed)",
    "Other format (Marketed)",
    "Frequency (Marketed)",
    "Other frequency - Marketed (Please specify)",
    "Final approved",
    master_orgentity_id,
    master_product_id,
    master_study_id,
    "Created by",
    "Current task"
) as
    select
        gm.master_id                                                       as "Record ID",
        gm.master_title                                                    as "Title",
        gm.type                                                            as "Record type",
        gm.orgentity                                                       as "Organization",
        gm.product                                                         as "Product",
        gm.territory                                                       as "Territory",
        gm.study                                                           as "Study",
        gm.process                                                         as "Core process",
        gm.wf_name                                                         as "Workflow",
        gm.dest_orgentity                                                  as "Destination",
        child_char4000_9                                                   as "Agreements between affiliate and HQ",
        gom_get_multi_val_lov(child_num_3, 'YESNO')                        as "Is reporting of periodic reports for medical devices required?"
        ,
        decode(child_num_1, 1, 'Yes', '')                                  as "Devices under investigation",
        child_char4000_4                                                   as "Format (Clinical)",
        gom_get_multi_val_lov(child_num_4, 'PRMD_FREQUENCY')               as "Frequency (Clinical)",
        child_char4000_3                                                   as "Other frequency - Clinical (Please specify)",
        decode(child_num_2, 1, 'Yes', '')                                  as "Marketed Devices",
        apex_item.text_from_lov(child_num_6, 'PRMD_FORMAT_MARKETED', null) as "Format (Marketed)",
        child_char4000_6                                                   as "Other format (Marketed)",
        gom_get_multi_val_lov(child_num_5, 'PRMD_FREQUENCY')               as "Frequency (Marketed)",
        child_char4000_5                                                   as "Other frequency - Marketed (Please specify)",
        decode(master_workflow_complete, 1, 'Yes', 'No')                   as "Final approved",
        gm.master_orgentity_id,
        gm.master_product_id,
        gm.master_study_id,
        gm.creator                                                         "Created by",
        gm.current_task_name                                               "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 98;

