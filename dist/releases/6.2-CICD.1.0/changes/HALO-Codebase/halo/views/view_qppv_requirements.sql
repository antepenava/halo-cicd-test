-- liquibase formatted sql
-- changeset HALO:1764329073135 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_qppv_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_qppv_requirements.sql:null:7eaa7b2c6e11136f3cfe0a26f91e8d4ffa0f5cc3:create

create or replace force editionable view halo.view_qppv_requirements (
    "Record ID",
    "Title",
    "Record type",
    "Organization",
    "Territory",
    "Product",
    "Study",
    "Core process",
    "Workflow",
    "Destination",
    "Agreements between affiliate and HQ",
    "Is a QPPV required",
    "QPPV location",
    "Final approved",
    master_orgentity_id,
    "Created by",
    "Current task"
) as
    select
        gm.master_id                                                 as "Record ID",
        gm.master_title                                              as "Title",
        gm.type                                                      as "Record type",
        gm.orgentity                                                 as "Organization",
        gm.territory                                                 as "Territory",
        gm.product                                                   as "Product",
        gm.study                                                     as "Study",
        gm.process                                                   as "Core process",
        gm.wf_name                                                   as "Workflow",
        gm.dest_orgentity                                            as "Destination",
        child_char4000_9                                             as "Agreements between affiliate and HQ",
        apex_item.text_from_lov(child_num_17, 'YESNO', null)         as "Is a QPPV required",
        apex_item.text_from_lov(child_num_19, 'QPPV LOCATION', null) as "QPPV location",
        decode(master_workflow_complete, 1, 'Yes', 'No')             as "Final approved",
        gm.master_orgentity_id,
        gm.creator                                                   "Created by",
        gm.current_task_name                                         "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 72;

