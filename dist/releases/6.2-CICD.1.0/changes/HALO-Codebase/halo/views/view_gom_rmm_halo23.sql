-- liquibase formatted sql
-- changeset HALO:1764329054931 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_rmm_halo23.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_rmm_halo23.sql:null:ed61a4943c0b9e0cef0fffbc458d28d15299e52b:create

create or replace force editionable view halo.view_gom_rmm_halo23 (
    "Record ID",
    "Title",
    "Record type",
    "Organization (Access)",
    "Product (Access)",
    "Territory (Access)",
    "Study (Access)",
    "Core process",
    "Workflow",
    "Destination",
    "1-ADDITIONAL MEASURES",
    "2-STUDY NUMBER",
    "3-ACTIVITY DESCRIPTION",
    "4-PRODUCT FAMILY",
    "5-PRODUCT TRADE NAME",
    "6-RECORD ID",
    "7-REVISION",
    "8-CURRENT REVISION",
    "Final approved",
    "Due Date"
) as
    select
        gm.master_id                                     as "Record ID",
        gm.master_title                                  as "Title",
        gm.type                                          as "Record type",
        gm.orgentity                                     as "Organization (Access)",
        gm.product                                       as "Product (Access)",
        gm.territory                                     as "Territory (Access)",
        gm.study                                         as "Study (Access)",
        gm.process                                       as "Core process",
        gm.wf_name                                       as "Workflow",
        gm.dest_orgentity                                as "Destination",
        child_char255_3                                  as "1-ADDITIONAL MEASURES",
        child_char255_4                                  as "2-STUDY NUMBER",
        child_char4000_1                                 as "3-ACTIVITY DESCRIPTION",
        child_char255_1                                  as "4-PRODUCT FAMILY",
        child_char255_2                                  as "5-PRODUCT TRADE NAME",
        child_id                                         as "6-RECORD ID",
        child_revision                                   as "7-REVISION",
        child_current_revision                           as "8-CURRENT REVISION",
        decode(master_workflow_complete, 1, 'Yes', 'No') as "Final approved",
        to_char(master_duedate, 'DD-MON-YYYY')           "Due date"
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 54
        and nvl(master_deactivated, 0) = 0;

