-- liquibase formatted sql
-- changeset HALODB:1764329901608 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_master_action.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_master_action.sql:null:4a336c61354f6b70a8b841bf7c467d1a6e53f466:create

create or replace force editionable view halodb.vw_gom_master_action (
    id,
    master_id,
    argus_case_num,
    argus_seq_num,
    action_type_id,
    action_status_id,
    action_description,
    item_responsible_user_id,
    item_group_id,
    item_open_date,
    item_due_date,
    item_completion_date,
    last_modified_date,
    nullified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
   --SRC.REVISION,   -- Dropped in B4
   --SRC.SEQ_NUM,   -- B4
        src.argus_case_num,
        src.argus_seq_num,
        src.action_type_id,
        src.action_status_id,
        src.action_description,
        src.item_responsible_user_id,
        src.item_group_id,
   --SRC.ITEM_DESCRIPTION,   -- B4
        src.item_open_date,
        src.item_due_date,
        src.item_completion_date,
        src.last_modified_date,
        src.nullified_date,   -- B4
        src.entity_id
    from
        halodb.gom_master_action src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

