-- liquibase formatted sql
-- changeset HALODB:1764329946326 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_unit.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_unit.sql:null:881e6cc218f63b980e8f1c23cf84d3bd3a537397:create

create or replace force editionable view halodb.vw_whodd_c_unit (
    whodd_c_unit_id,
    whodd_c_version_id,
    unit_id,
    unit_text,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_unit_id,
        src.whodd_c_version_id,
        src.unit_id,
        src.unit_text,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_unit src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

