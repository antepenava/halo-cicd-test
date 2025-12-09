-- liquibase formatted sql
-- changeset HALODB:1764329932698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_message_result.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_message_result.sql:null:2ed27b03258af617f3a4b101d63f80f0d3ebcaf4:create

create or replace force editionable view halodb.vw_mpd_message_result (
    mpd_message_result_id,
    mpd_message_id,
    entity_type_code,
    operation_type,
    sender_local_code,
    halo_code_in,
    halo_code_out,
    result_status,
    result_code,
    result_text,
    result_timestamp,
    bad_field,
    bad_value,
    last_modified_date
) as
    select
        src.mpd_message_result_id,
        src.mpd_message_id,
        src.entity_type_code,
        src.operation_type,
        src.sender_local_code,
        src.halo_code_in,
        src.halo_code_out,
        src.result_status,
        src.result_code,
        src.result_text,
        src.result_timestamp,
        src.bad_field,
        src.bad_value,
        src.last_modified_date
    from
        halodb.mpd_message_result src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

