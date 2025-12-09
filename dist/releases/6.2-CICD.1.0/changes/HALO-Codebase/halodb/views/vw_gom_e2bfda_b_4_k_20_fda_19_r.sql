-- liquibase formatted sql
-- changeset HALODB:1764329892400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2bfda_b_4_k_20_fda_19_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2bfda_b_4_k_20_fda_19_r.sql:null:76841246c528eb400f4992b300c74d72f4d82aba:create

create or replace force editionable view halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r (
    id,
    product_id,
    master_id,
    revision,
    seq_num,
    b_4_k_20_fda_19_1a,
    b_4_k_20_fda_19_1b,
    last_modified_date,
    entity_id
) as
    select
        id,
        product_id,
        master_id,
        revision,
        seq_num,
        b_4_k_20_fda_19_1a,
        b_4_k_20_fda_19_1b,
        last_modified_date,
        entity_id
    from
        halodb.gom_e2bfda_b_4_k_20_fda_19_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

