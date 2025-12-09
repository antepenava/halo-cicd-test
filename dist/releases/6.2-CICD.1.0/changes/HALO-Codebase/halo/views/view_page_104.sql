-- liquibase formatted sql
-- changeset HALO:1764329061254 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_104.sql
-- sqlcl_snapshot src/database/halo/views/view_page_104.sql:null:aff0a90b309e58b8e248d97fe23c0032ecc90477:create

create or replace force editionable view halo.view_page_104 (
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
    "1-SPONSOR",
    "2-STUDY STATUS",
    "3-STUDY PHASE",
    "4-STUDY PERIOD - START",
    "5-STUDY PERIOD - END (PLANNED)",
    "6-STUDY PERIOD - END (ACTUAL)",
    "7-STUDY PROJECT ID",
    "8-EUDRACT NUMBER",
    "9-TRIAL ID",
    "10-ACTIVE INGREDIENT(S)",
    "11-STUDY DRUG IDENTIFER",
    "12-STUDY PASS STATUS",
    "13-STUDY PASS STATUS (EU)",
    "14-STUDY PAES STATUS",
    "15-OBJECTIVE(S)",
    "16-KEYWORD(S)",
    "17-FOCUS",
    "18-ENROLLMENT",
    "19-TERRITORY NOTES",
    "Final approved"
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
        child_char255_1                                  as "1-SPONSOR",
        child_char255_2                                  as "2-STUDY STATUS",
        child_char255_3                                  as "3-STUDY PHASE",
        child_date_1                                     as "4-STUDY PERIOD - START",
        child_date_3                                     as "5-STUDY PERIOD - END (PLANNED)",
        child_date_2                                     as "6-STUDY PERIOD - END (ACTUAL)",
        child_char255_10                                 as "7-STUDY PROJECT ID",
        child_char255_9                                  as "8-EUDRACT NUMBER",
        child_char255_11                                 as "9-TRIAL ID",
        child_char255_12                                 as "10-ACTIVE INGREDIENT(S)",
        child_char255_13                                 as "11-STUDY DRUG IDENTIFER",
        child_char255_14                                 as "12-STUDY PASS STATUS",
        child_char255_16                                 as "13-STUDY PASS STATUS (EU)",
        child_char255_15                                 as "14-STUDY PAES STATUS",
        child_char4000_5                                 as "15-OBJECTIVE(S)",
        child_char4000_2                                 as "16-KEYWORD(S)",
        child_char4000_3                                 as "17-FOCUS",
        child_char4000_4                                 as "18-ENROLLMENT",
        child_char4000_6                                 as "19-TERRITORY NOTES",
        decode(master_workflow_complete, 1, 'Yes', 'No') as "Final approved"
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
                                           and master_deactivated = 0
                                           and master_wf_id = 401
    where
            child_current_revision = 1
        and page_id = 104;

