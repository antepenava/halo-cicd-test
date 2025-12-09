-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987746 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_message_result.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_message_result.sql:null:21663191bef7f8c3c6b9338d2b9ab8351495a9f2:create

create or replace force editionable view interface_datamart.vw_mpd_message_result (
    mpd_message_result_id,
    mpd_message_id,
    bad_field,
    bad_value,
    entity_type_code,
    halo_code_in,
    halo_code_out,
    operation_type,
    result_code,
    result_status,
    result_text,
    result_timestamp,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_message_result_id,
        src.mpd_message_id,
        src.bad_field,
        src.bad_value,
        src.entity_type_code,
        src.halo_code_in,
        src.halo_code_out,
        src.operation_type,
        src.result_code,
        src.result_status,
        src.result_text,
        src.result_timestamp,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_message_result src;

