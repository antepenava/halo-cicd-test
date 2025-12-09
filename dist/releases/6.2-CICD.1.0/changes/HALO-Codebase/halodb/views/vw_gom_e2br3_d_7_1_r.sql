-- liquibase formatted sql
-- changeset HALODB:1764329894686 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d_7_1_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d_7_1_r.sql:null:039ee9e99029915835a2bfa88c8389a5485305a1:create

create or replace force editionable view halodb.vw_gom_e2br3_d_7_1_r (
    id,
    master_id,
    revision,
    seq_num,
    d_7_1_r_1a,
    d_7_1_r_1b,
    d_7_1_r_1b_pt_code,
    d_7_1_r_1b_hlt_code,
    d_7_1_r_1b_hlgt_code,
    d_7_1_r_1b_soc_code,
    d_7_1_r_2,
    d_7_1_r_3,
    d_7_1_r_4,
    d_7_1_r_5,
    d_7_1_r_5_local,
    d_7_1_r_locallang,
    d_7_1_r_6,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_7_1_r_1a,
        src.d_7_1_r_1b,
        src.d_7_1_r_1b_pt_code,
        src.d_7_1_r_1b_hlt_code,
        src.d_7_1_r_1b_hlgt_code,
        src.d_7_1_r_1b_soc_code,
        src.d_7_1_r_2,
        src.d_7_1_r_3,
        src.d_7_1_r_4,
        src.d_7_1_r_5,
        src.d_7_1_r_5_local,   -- New final
        src.d_7_1_r_locallang,
        src.d_7_1_r_6,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_d_7_1_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

