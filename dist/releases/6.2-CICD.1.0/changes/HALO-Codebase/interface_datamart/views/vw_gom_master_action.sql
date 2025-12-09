-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329963443 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_master_action.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_master_action.sql:null:2d8c57bdb1765bd9d9cdcb5c2acc5ef3ae058f0a:create

create or replace force editionable view interface_datamart.vw_gom_master_action (
    gom_master_action_id,
    master_id,
    action_type_id,
    action_status_id,
    item_responsible_user_id,
    item_group_id,
    argus_case_num,
    argus_seq_num,
    action_description,
    item_open_date,
    item_due_date,
    item_completion_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as gom_master_action_id,
        src.master_id,
   --SRC.REVISION,   -- Dropped in B4
   --SRC.SEQ_NUM,   -- B4
        src.action_type_id,
        src.action_status_id,
        src.item_responsible_user_id,
        src.item_group_id,
        src.argus_case_num,
        src.argus_seq_num,
        src.action_description,
   --SRC.ITEM_DESCRIPTION,
        src.item_open_date,
        src.item_due_date,
        src.item_completion_date,
        src.nullified_date,   -- B4
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_master_action src;

