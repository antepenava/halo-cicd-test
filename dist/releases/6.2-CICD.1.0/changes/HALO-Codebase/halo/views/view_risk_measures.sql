-- liquibase formatted sql
-- changeset HALO:1764329073620 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_risk_measures.sql
-- sqlcl_snapshot src/database/halo/views/view_risk_measures.sql:null:a09336ba83dddd4affadc2f9a85d23a44a0da52e:create

create or replace force editionable view halo.view_risk_measures (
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
    "1-PRODUCT FAMILY",
    "2-PRODUCT TRADENAME",
    "3-ADDITIONAL MEASURES",
    "4-STUDY NUMBER",
    "5-ACTIVITY DESCRIPTION",
    "6-RECORD ID",
    "7-REVISION",
    "8-CURRENT REVISION",
    "Final approved",
    "Due date",
    "Milestone",
    "MAH Notes",
    comments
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
        child_char4000_3                                 as "1-PRODUCT FAMILY",
        child_char255_2                                  as "2-PRODUCT TRADENAME",
        child_char255_3                                  as "3-ADDITIONAL MEASURES",
        child_char255_5                                  as "4-STUDY NUMBER",
        child_char4000_1                                 as "5-ACTIVITY DESCRIPTION",
        child_id                                         as "6-RECORD ID",
        child_revision                                   as "7-REVISION",
        child_current_revision                           as "8-CURRENT REVISION",
        decode(master_workflow_complete, 1, 'Yes', 'No') as "Final approved",
        to_char(gm.master_duedate, 'DD-MON-YYYY')        "Due date",
        to_char(child_date_5, 'DD-MON-YYYY')             as "Milestone",
        child_char255_4                                  "MAH Notes",
        child_char4000_2                                 comments
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 54
        and nvl(master_deactivated, 0) = 0;

