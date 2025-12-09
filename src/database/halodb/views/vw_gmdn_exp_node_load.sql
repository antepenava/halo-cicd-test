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


-- sqlcl_snapshot {"hash":"639ae4774d5e1eaa8d9d8576e8849e1292a9d559","type":"VIEW","name":"VW_GMDN_EXP_NODE_LOAD","schemaName":"HALODB","sxml":""}