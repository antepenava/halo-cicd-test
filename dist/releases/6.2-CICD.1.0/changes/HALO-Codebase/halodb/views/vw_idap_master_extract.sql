-- liquibase formatted sql
-- changeset HALODB:1764329915448 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idap_master_extract.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idap_master_extract.sql:null:f6c9bb62c5db8b72b9e76a7f588a6f3c25902eec:create

create or replace force editionable view halodb.vw_idap_master_extract (
    instance_id,
    master_id,
    revision,
    master_title,
    start_timestamp,
    end_timestamp,
    run_status,
    batch_zip,
    error_message,
    batch_filename
) as
    select
        instance_id,
        master_id,
        revision,
        master_title,
        start_timestamp,
        end_timestamp,
        run_status,
        batch_zip,
        error_message,
        batch_filename
    from
        halodb.idap_master_extract src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

