-- liquibase formatted sql
-- changeset HALODB:1764329886332 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_exp_node_term_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_exp_node_term_load.sql:null:328774560457afb7ba3274be219d2a896dbfcefd:create

create or replace force editionable view halodb.vw_gmdn_exp_node_term_load (
    ct_code,
    term_code
) as
    select
        ct_code,
        term_code
    from
        halodb.gmdn_exp_node_term_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

