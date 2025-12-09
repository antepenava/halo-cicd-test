-- liquibase formatted sql
-- changeset HALODB:1764329942798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_dsource.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_dsource.sql:null:073cfb9117a68bf57c85a9b36ea8cd4f98f8660f:create

create or replace force editionable view halodb.vw_whodd_b_dsource (
    whodd_b_dsource_id,
    whodd_b_version_id,
    reference_code,
    reference,
    country_code,
    language_code,
    last_modified_date
) as
    select
        src.whodd_b_dsource_id,
        src.whodd_b_version_id,
        src.reference_code,
        src.reference,
        src.country_code,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_b_dsource src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

