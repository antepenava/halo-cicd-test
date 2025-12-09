-- liquibase formatted sql
-- changeset HALODB:1764329903900 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_child_list.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_child_list.sql:null:524812d9f3b2d4e8ec1d555aeb9b7eb337493c57:create

create or replace force editionable view halodb.vw_gom_process_child_list (
    child_list_id,
    master_id,
    master_revision,
    page_id,
    child_num_1,
    child_num_2,
    child_char255_1,
    child_char255_2,
    child_char255_3,
    child_char255_4,
    child_char4000_1,
    child_char4000_2,
    child_date_1,
    child_date_2,
    child_timestamp_1,
    child_timestamp_2,
    last_modified_date,
    entity_id
) as
    select
        src.child_list_id,
        src.master_id,
        src.master_revision,
        src.page_id,
        src.child_num_1,
        src.child_num_2,
        src.child_char255_1,
        src.child_char255_2,
        src.child_char255_3,
        src.child_char255_4,
        src.child_char4000_1,
        src.child_char4000_2,
        src.child_date_1,
        src.child_date_2,
        src.child_timestamp_1,
        src.child_timestamp_2,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_process_child_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

