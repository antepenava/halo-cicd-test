-- liquibase formatted sql
-- changeset HALODB:1764329944599 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_link_korea_version.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_link_korea_version.sql:null:e34efdad7cff51de10663c046920ee59235c8349:create

create or replace force editionable view halodb.vw_whodd_c_link_korea_version (
    whodd_c_link_korea_version_id,
    version,
    short_version,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_c_link_korea_version_id,
        src.version,
        src.short_version,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_c_link_korea_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

