-- liquibase formatted sql
-- changeset HALODB:1764329947469 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_crt_jp_version.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_crt_jp_version.sql:null:ab59b242951cf3aac6ae1fff59f1e36cae637cf6:create

create or replace force editionable view halodb.vw_whodd_crt_jp_version (
    whodd_crt_jp_version_id,
    version,
    short_version,
    language_code,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_crt_jp_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_crt_jp_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

