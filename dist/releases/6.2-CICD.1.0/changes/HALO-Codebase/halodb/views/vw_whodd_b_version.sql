-- liquibase formatted sql
-- changeset HALODB:1764329943658 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_version.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_version.sql:null:368d72855b50ca77dc1aaa0674fc2afbb0339d4a:create

create or replace force editionable view halodb.vw_whodd_b_version (
    whodd_b_version_id,
    version,
    short_version,
    language_code,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_b_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_b_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

