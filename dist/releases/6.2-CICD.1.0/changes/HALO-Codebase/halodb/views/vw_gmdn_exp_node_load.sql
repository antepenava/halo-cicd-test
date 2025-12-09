-- liquibase formatted sql
-- changeset HALODB:1764329886265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_exp_node_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_exp_node_load.sql:null:639ae4774d5e1eaa8d9d8576e8849e1292a9d559:create

create or replace force editionable view halodb.vw_gmdn_exp_node_load (
    gmdn_id,
    gmdn_path,
    gmdn_code,
    gmdn_name,
    gmdn_definition
) as
    select
        gmdn_id,
        gmdn_path,
        gmdn_code,
        gmdn_name,
        gmdn_definition
    from
        halodb.gmdn_exp_node_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

