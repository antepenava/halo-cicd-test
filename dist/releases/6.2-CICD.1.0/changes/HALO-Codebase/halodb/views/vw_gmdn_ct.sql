-- liquibase formatted sql
-- changeset HALODB:1764329885845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_ct.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_ct.sql:null:93c2ca6ef8b2a61ea5e000204e4f16cd12b73d45:create

create or replace force editionable view halodb.vw_gmdn_ct (
    gmdn_ct_id,
    gmdn_ct_code,
    gmdn_ct_name,
    gmdn_ct_definition,
    created_date,
    modified_date,
    nullified_date,
    last_modified_date
) as
    select
        src.gmdn_ct_id,
        src.gmdn_ct_code,
        src.gmdn_ct_name,
        src.gmdn_ct_definition,
        src.created_date,
        src.modified_date,
        src.nullified_date,
        src.last_modified_date
    from
        halodb.gmdn_ct src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

