-- liquibase formatted sql
-- changeset HALODB:1764329948150 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg_version.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg_version.sql:null:bd8d023e9f16644d6741c8af988c4b2f9e5be44d:create

create or replace force editionable view halodb.vw_whodd_sdg_version (
    whodd_sdg_version_id,
    version,
    short_version,
    language_code,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_sdg_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_sdg_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

