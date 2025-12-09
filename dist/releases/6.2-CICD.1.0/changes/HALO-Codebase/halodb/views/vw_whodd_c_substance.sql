-- liquibase formatted sql
-- changeset HALODB:1764329945973 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_substance.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_substance.sql:null:23367337d40f02888548e9ac28ab8d6de2ef318a:create

create or replace force editionable view halodb.vw_whodd_c_substance (
    whodd_c_substance_id,
    whodd_c_version_id,
    substance_id,
    cas_number,
    language_code,
    substance_name,
    substance_name_lang_code,
    reference_year,
    reference_code,
    last_modified_date
) as
    select
        src.whodd_c_substance_id,
        src.whodd_c_version_id,
        src.substance_id,
        src.cas_number,
        src.language_code,
        src.substance_name,
        src.substance_name_lang_code,
        src.reference_year,
        src.reference_code,
        src.last_modified_date
    from
        halodb.whodd_c_substance src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

