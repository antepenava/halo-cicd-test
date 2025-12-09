-- liquibase formatted sql
-- changeset HALODB:1764329943526 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_substances.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_substances.sql:null:94b23c9666b288a583f85c3193de302b8b5b863e:create

create or replace force editionable view halodb.vw_whodd_b_substances (
    whodd_b_substances_id,
    whodd_b_version_id,
    cas_number,
    substance_name,
    substance_name_lang_code,
    reference_year,
    reference_code,
    language_code,
    last_modified_date
) as
    select
        src.whodd_b_substances_id,
        src.whodd_b_version_id,
        src.cas_number,
        src.substance_name,
        src.substance_name_lang_code,
        src.reference_year,
        src.reference_code,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_b_substances src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

