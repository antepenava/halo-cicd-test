-- liquibase formatted sql
-- changeset HALO:1764329072972 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_pv_system_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_pv_system_requirements.sql:null:801f7d96c7a5f25f8b5ab090111a7b879e526b10:create

create or replace force editionable view halo.view_pv_system_requirements (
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
    "PV system required?",
    "PV System requirements",
    "PV Master file required?",
    "PV Master file requirements covered by",
    "Regulators name for document",
    "Final approved",
    master_orgentity_id,
    "Created by",
    "Current task"
) as
    select
        gm.master_id                                                                         as "Record ID",
        gm.master_title                                                                      as "Title",
        gm.type                                                                              as "Record type",
        gm.orgentity                                                                         as "Organization",
        gm.product                                                                           as "Product",
        gm.territory                                                                         as "Territory",
        gm.study                                                                             as "Study",
        gm.process                                                                           as "Core process",
        gm.wf_name                                                                           as "Workflow",
        gm.dest_orgentity                                                                    as "Destination",
        child_char4000_9                                                                     as "Agreements between affiliate and HQ"
        ,
        apex_item.text_from_lov(child_num_2, 'YESNO', null)                                  as "PV system required?",
        gom_get_multi_val_lov(child_char255_3, 'PV_SYSTEM_REQUIREMENT_LEGISLATION_COVERAGE') as "PV System requirements",
        apex_item.text_from_lov(child_num_3, 'YESNO', null)                                  as "PV Master file required?",
        gom_get_multi_val_lov(child_char255_2, 'PV_MASTERFILE_REQUIREMENT_COVERAGE')         as "PV Master file requirements covered by"
        ,
        child_char255_5                                                                      as "Regulators name for document",
        decode(master_workflow_complete, 1, 'Yes', 'No')                                     as "Final approved",
        gm.master_orgentity_id,
        gm.creator                                                                           "Created by",
        gm.current_task_name                                                                 "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 71;

