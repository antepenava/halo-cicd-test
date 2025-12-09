-- liquibase formatted sql
-- changeset HALODB:1764329946724 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_version.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_version.sql:null:7388fa6453f97de3ffc933c5148a666be0fa0854:create

create or replace force editionable view halodb.vw_whodd_c_version (
    whodd_c_version_id,
    version,
    short_version,
    language_code,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_c_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_c_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

