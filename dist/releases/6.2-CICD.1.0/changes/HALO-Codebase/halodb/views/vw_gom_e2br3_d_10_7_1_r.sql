-- liquibase formatted sql
-- changeset HALODB:1764329894192 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d_10_7_1_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d_10_7_1_r.sql:null:a6981baaaee67360837c4ebb967a959c031b9b38:create

create or replace force editionable view halodb.vw_gom_e2br3_d_10_7_1_r (
    id,
    master_id,
    revision,
    seq_num,
    d_10_7_1_r_1a,
    d_10_7_1_r_1b,
    d_10_7_1_r_1b_pt_code,
    d_10_7_1_r_1b_hlt_code,
    d_10_7_1_r_1b_hlgt_code,
    d_10_7_1_r_1b_soc_code,
    d_10_7_1_r_2,
    d_10_7_1_r_3,
    d_10_7_1_r_4,
    d_10_7_1_r_5,
    d_10_7_1_r_5_local,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_10_7_1_r_1a,
        src.d_10_7_1_r_1b,
        src.d_10_7_1_r_1b_pt_code,
        src.d_10_7_1_r_1b_hlt_code,
        src.d_10_7_1_r_1b_hlgt_code,
        src.d_10_7_1_r_1b_soc_code,
        src.d_10_7_1_r_2,
        src.d_10_7_1_r_3,
        src.d_10_7_1_r_4,
        src.d_10_7_1_r_5,
        src.d_10_7_1_r_5_local,   -- B2: Only local field, no LOCALTEXT nor LOCALLANG
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_d_10_7_1_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

