-- liquibase formatted sql
-- changeset HALODB:1764329946591 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_unit_x.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_unit_x.sql:null:757dcfe1436efa8b15f6ab2f2edc8b284fcbeb2c:create

create or replace force editionable view halodb.vw_whodd_c_unit_x (
    whodd_c_unit_x_id,
    whodd_c_version_id,
    unit_id,
    unit_text,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_unit_x_id,
        src.whodd_c_version_id,
        src.unit_id,
        src.unit_text,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_unit_x src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

