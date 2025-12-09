-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955376 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_extensive_review.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_extensive_review.sql:null:413a7acf34cc4dd1000ce41c38f97b431cf5684d:create

create or replace force editionable view interface_datamart.vw_extensive_review (
    master_id,
    revision,
    child_current_revision,
    review_outcome,
    review_date,
    review_comments,
    child_unique_id,
    child_sequence_no,
    source_rowid,
    last_modified_date
) as
    select
        src.child_id           as master_id,
        src.child_revision     as revision,
        src.child_current_revision,
        src.child_char4000_1   as review_outcome,  -- Review outcome        
        src.child_date_1       as review_date,         -- Date of Review
        src.child_clob         as review_comments,       -- Review comments
        src.child_unique_id,
        src.child_sequence_no,
        src.rowid              as source_rowid,
        src.last_modified_date as last_modified_date
    from
        halodb.vw_gom_process_child src
    where
        src.page_id = '301';

