-- liquibase formatted sql
-- changeset HALODB:1764329885992 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_ct_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_ct_hierarchy.sql:null:ee335d9ea6ca964d84129010a36495e5cd977175:create

create or replace force editionable view halodb.vw_gmdn_ct_hierarchy (
    gmdn_ct_hierarchy_id,
    gmdn_id,
    gmdn_ct_code,
    gmdn_parent_id,
    gmdn_level,
    gmdn_name,
    gmdn_definition,
    created_date,
    nullified_date,
    last_modified_date
) as
    select
        src.gmdn_ct_hierarchy_id,
        src.gmdn_id,
        src.gmdn_ct_code,
        src.gmdn_parent_id,
        src.gmdn_level,
        src.gmdn_name,
        src.gmdn_definition,
        src.created_date,
        src.nullified_date,
        src.last_modified_date
    from
        halodb.gmdn_ct_hierarchy src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

