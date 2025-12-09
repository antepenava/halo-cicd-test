-- liquibase formatted sql
-- changeset HALODB:1764329895363 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d_9_4_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d_9_4_r.sql:null:6a07d4f017abb29aa7013feb2b367ff976d11448:create

create or replace force editionable view halodb.vw_gom_e2br3_d_9_4_r (
    id,
    master_id,
    revision,
    seq_num,
    d_9_4_r_1a,
    d_9_4_r_1b,
    d_9_4_r_1b_pt_code,
    d_9_4_r_1b_hlt_code,
    d_9_4_r_1b_hlgt_code,
    d_9_4_r_1b_soc_code,
    d_9_4_r_2,
    d_9_4_r_2_local,
    d_9_4_r_locallang,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_9_4_r_1a,
        src.d_9_4_r_1b,
        src.d_9_4_r_1b_pt_code,
        src.d_9_4_r_1b_hlt_code,
        src.d_9_4_r_1b_hlgt_code,
        src.d_9_4_r_1b_soc_code,
        src.d_9_4_r_2,
        src.d_9_4_r_2_local,   -- New and final
        src.d_9_4_r_locallang,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_d_9_4_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

