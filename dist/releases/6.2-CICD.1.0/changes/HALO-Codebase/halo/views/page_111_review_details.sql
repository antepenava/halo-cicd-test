-- liquibase formatted sql
-- changeset HALO:1764329022430 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\page_111_review_details.sql
-- sqlcl_snapshot src/database/halo/views/page_111_review_details.sql:null:b6917a89941575e23fa6115c2d7003bbe41b5305:create

create or replace force editionable view halo.page_111_review_details (
    child_id,
    "Audit Title",
    "Type of Finding",
    "Audit Report ID",
    "CAPA ACTION ID",
    "RESPONSIBLE FUNCTION",
    "RESPONSIBLE AREA",
    "CAPA SUMMARY FOR PSMF",
    "Relevant for PSMF?",
    "OVERALL STATUS",
    "ISSUE REC. ID",
    category,
    "CATEGORY (DETAILED)",
    "DESCRIPTION OF OBSERVATION",
    "Final audit report date",
    reference,
    "IS CONSIDERED EXTERNAL?",
    "ORIGINATING FROM PREVIOUSLY LISTED AUDIT?",
    comments,
    "PLANNED RESOLUTION DATE",
    "SUMMARY OF RESOLUTION",
    "Completion date",
    "Audit Finding text",
    child_revision,
    child_sequence_no,
    child_unique_id,
    "Title (issue record)",
    "CATEGORY FREETEXT",
    "CATEGORY (DETAILED) FREETEXT"
) as
    select
        child_id,
        child_char255_4  "Audit Title",
        master_type      as "Type of Finding",
        child_char255_15 as "Audit Report ID",
        child_char255_5  as "CAPA ACTION ID",
        child_char255_1  as "RESPONSIBLE FUNCTION",
        child_char255_2  as "RESPONSIBLE AREA",
        child_clob_1     as "CAPA SUMMARY FOR PSMF",
        child_num_4      as "Relevant for PSMF?",
        child_num_3      as "OVERALL STATUS",
        child_char255_3  as "ISSUE REC. ID",
        child_num_1      as category,
        child_num_2      as "CATEGORY (DETAILED)",
        child_char4000_1 as "DESCRIPTION OF OBSERVATION",
        child_date_3     as "Final audit report date",
        child_char4000_2 as reference,
        child_num_5      as "IS CONSIDERED EXTERNAL?",
        child_char255_7  as "ORIGINATING FROM PREVIOUSLY LISTED AUDIT?",
        child_char4000_6 as comments,
        child_date_1     as "PLANNED RESOLUTION DATE",
        child_clob_2     as "SUMMARY OF RESOLUTION",
        child_date_2     as "Completion date",
        child_clob_1     as "Audit Finding text",
        child_revision,
        child_sequence_no,
        child_unique_id,
        master_title     "Title (issue record)",
        child_char255_11 as "CATEGORY FREETEXT",
        child_char255_12 as "CATEGORY (DETAILED) FREETEXT"
    from
             gom_process_child
        join gom_process_master on nvl(master_deactivated, 0) = 0
                                   and current_revision = 1
                                   and master_id = child_id
                                   and child_revision = revision
    where
            child_current_revision = 1
        and page_id = 111;

