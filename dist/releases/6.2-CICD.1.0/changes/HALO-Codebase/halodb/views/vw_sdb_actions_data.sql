-- liquibase formatted sql
-- changeset HALODB:1764329939543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_sdb_actions_data.sql
-- sqlcl_snapshot src/database/halodb/views/vw_sdb_actions_data.sql:null:1bf3f52e304e82967dd3765c9e37516749300e49:create

create or replace force editionable view halodb.vw_sdb_actions_data (
    id,
    sdbnumber,
    processed,
    process_record_id,
    sender_local_code,
    date_open,
    date_due,
    date_done,
    description,
    action_status,
    deleted,
    action_type,
    process_record_revision,
    seq_num,
    entity_id
) as
    select
        src.id,
        src.sdbnumber,
        src.processed,
        src.process_record_id,
        src.sender_local_code,
        src.date_open,
        src.date_due,
        src.date_done,
        src.description,
        src.action_status,
        src.deleted,
        src.action_type,
        src.process_record_revision,
        src.seq_num,
        src.entity_id
    from
        halodb.sdb_actions_data src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

