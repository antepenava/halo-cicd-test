-- liquibase formatted sql
-- changeset HALODB:1764329896480 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_g_k_10_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_g_k_10_r.sql:null:33d834fe29da11e07037aea1e5712eec65298de9:create

create or replace force editionable view halodb.vw_gom_e2br3_g_k_10_r (
    id,
    master_id,
    revision,
    g_k_10_r,
    product_id,
    seq_num,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.g_k_10_r,
        src.product_id,
        src.seq_num,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_g_k_10_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

