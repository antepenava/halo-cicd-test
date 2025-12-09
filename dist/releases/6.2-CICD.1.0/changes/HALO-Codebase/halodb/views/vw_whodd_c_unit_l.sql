-- liquibase formatted sql
-- changeset HALODB:1764329946470 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_unit_l.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_unit_l.sql:null:b15d4811057c8c3b2947afd0ab983b72c9343670:create

create or replace force editionable view halodb.vw_whodd_c_unit_l (
    whodd_c_unit_l_id,
    whodd_c_version_id,
    unit_id,
    unit_text,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_unit_l_id,
        src.whodd_c_version_id,
        src.unit_id,
        src.unit_text,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_unit_l src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

