-- liquibase formatted sql
-- changeset HALODB:1764329945660 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_reference.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_reference.sql:null:b06deaba592db9a468d5e06976d075a2c525e500:create

create or replace force editionable view halodb.vw_whodd_c_reference (
    whodd_c_reference_id,
    whodd_c_version_id,
    reference_code,
    reference,
    country_code,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_reference_id,
        src.whodd_c_version_id,
        src.reference_code,
        src.reference,
        src.country_code,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_reference src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

