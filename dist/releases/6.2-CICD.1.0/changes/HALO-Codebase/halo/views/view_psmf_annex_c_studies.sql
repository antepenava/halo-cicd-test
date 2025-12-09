-- liquibase formatted sql
-- changeset HALO:1764329072411 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_psmf_annex_c_studies.sql
-- sqlcl_snapshot src/database/halo/views/view_psmf_annex_c_studies.sql:null:e6588935b03418f2a78defe88e2731a506187936:create

create or replace force editionable view halo.view_psmf_annex_c_studies (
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
    "Territories",
    "Study status",
    "Study period start",
    "Study period end",
    "Study Project ID",
    "Keyword",
    "Focus",
    "Enrolment",
    "Final approved"
) as
    select
        gm.master_id                                           as "Record ID",
        gm.master_title                                        as "Title",
        gm.type                                                as "Record type",
        gm.orgentity                                           as "Organization (Access)",
        gm.product                                             as "Product (Access)",
        gm.territory                                           as "Territory (Access)",
        gm.study                                               as "Study (Access)",
        gm.process                                             as "Core process",
        gm.wf_name                                             as "Workflow",
        gm.dest_orgentity                                      as "Destination",
        gom_get_multi_val_lov(child_char4000_1, 'TERRITORIES') as "Territories",
        child_char255_2                                        as "Study status",
        child_date_1                                           as "Study period start",
        child_date_2                                           as "Study period end",
        child_char255_3                                        as "Study Project ID",
        child_char4000_2                                       as "Keyword",
        child_char4000_3                                       as "Focus",
        child_char4000_4                                       as "Enrolment",
        decode(master_workflow_complete, 1, 'Yes', 'No')       as "Final approved"
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
                                           and nvl(gm.master_deactivated, 0) = 0
    where
            child_current_revision = 1
        and gom_master_access(child_id) > 0
        and page_id = 104;

