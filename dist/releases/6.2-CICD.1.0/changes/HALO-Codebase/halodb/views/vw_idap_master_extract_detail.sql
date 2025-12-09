-- liquibase formatted sql
-- changeset HALODB:1764329915532 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idap_master_extract_detail.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idap_master_extract_detail.sql:null:9c73730e509ee8679ac98885a633fe981b43d8b2:create

create or replace force editionable view halodb.vw_idap_master_extract_detail (
    instance_id,
    master_id,
    revision,
    substance_group_master_id,
    substance_group_revision,
    substance_group_id,
    substance_group_name,
    file_type,
    middle_level,
    low_level,
    file_name,
    file_content,
    run_status,
    start_timestamp,
    end_timestamp,
    error_message
) as
    select
        instance_id,
        master_id,
        revision,
        substance_group_master_id,
        substance_group_revision,
        substance_group_id,
        substance_group_name,
        file_type,
        middle_level,
        low_level,
        file_name,
        file_content,
        run_status,
        start_timestamp,
        end_timestamp,
        error_message
    from
        halodb.idap_master_extract_detail src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

