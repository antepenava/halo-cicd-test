-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994307 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_sdb_actions_data.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_sdb_actions_data.sql:null:48b1b391ba4bf97fa94789115508d345f9d901e5:create

create or replace force editionable view interface_datamart.vw_sdb_actions_data (
    id,
    process_record_id,
    seq_num,
    sdbnumber,
    processed,
    sender_local_code,
    date_open,
    date_due,
    date_done,
    description,
    action_status,
    deleted,
    action_type,
    process_record_revision,
    source_rowid
) as
    select
        src.id,
        src.process_record_id,
        src.seq_num,
        src.sdbnumber,
        src.processed,
        src.sender_local_code,
        src.date_open,
        src.date_due,
        src.date_done,
        src.description,
        src.action_status,
        src.deleted,
        src.action_type,
        src.process_record_revision,
        src.rowid as source_rowid
    from
        halodb.vw_sdb_actions_data src;

