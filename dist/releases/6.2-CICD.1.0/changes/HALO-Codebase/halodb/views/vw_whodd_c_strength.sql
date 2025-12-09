-- liquibase formatted sql
-- changeset HALODB:1764329945829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_strength.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_strength.sql:null:58cdc92cb6390ca731d06e37f03d94c6359aa7b9:create

create or replace force editionable view halodb.vw_whodd_c_strength (
    whodd_c_strength_id,
    whodd_c_version_id,
    strength_id,
    strength_text,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_strength_id,
        src.whodd_c_version_id,
        src.strength_id,
        src.strength_text,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_strength src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

