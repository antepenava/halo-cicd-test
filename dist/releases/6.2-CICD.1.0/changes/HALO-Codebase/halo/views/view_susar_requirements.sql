-- liquibase formatted sql
-- changeset HALO:1764329075173 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_susar_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_susar_requirements.sql:null:0a9033f04780c65cd9c6d1f08c1a4f8cdcdda4e1:create

create or replace force editionable view halo.view_susar_requirements (
    "Record ID",
    "Title",
    "Record type",
    "Organization",
    "Territory",
    "Study",
    "Core process",
    "Workflow",
    "Destination",
    "Agreements between affiliate and HQ",
    "Is periodic SUSARs required?",
    "Does information need to be unblinded?",
    "When are SUSARS required",
    "Other periodicity",
    "For which products are SUSARs required?",
    "Final approved",
    master_orgentity_id,
    "Created by",
    "Current task"
) as
    select
        gm.master_id                                                            as "Record ID",
        gm.master_title                                                         as "Title",
        gm.type                                                                 as "Record type",
        gm.orgentity                                                            as "Organization",
        gm.territory                                                            as "Territory",
        gm.study                                                                as "Study",
        gm.process                                                              as "Core process",
        gm.wf_name                                                              as "Workflow",
        gm.dest_orgentity                                                       as "Destination",
        child_char4000_9                                                        as "Agreements between affiliate and HQ",
        gom_get_multi_val_lov(child_num_3, 'YESNO')                             as "Is periodic SUSARs required?",
        gom_get_multi_val_lov(child_num_4, 'YESNO')                             as "Does information need to be unblinded?",
        gom_get_multi_val_lov(child_num_5, 'PSUR_DMC_EC_REPORTING_PERIODICITY') as "When are SUSARS required",
        child_char255_2                                                         as "Other periodicity",
        gom_get_multi_val_lov(child_char255_3, 'SUSAR_PRODUCT_DETAILS')         as "For which products are SUSARs required?",
        decode(master_workflow_complete, 1, 'Yes', 'No')                        as "Final approved",
        gm.master_orgentity_id,
        gm.creator                                                              "Created by",
        gm.current_task_name                                                    "Current task"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 85;

