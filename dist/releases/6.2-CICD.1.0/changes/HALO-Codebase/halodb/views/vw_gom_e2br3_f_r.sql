-- liquibase formatted sql
-- changeset HALODB:1764329896165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_f_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_f_r.sql:null:2265118317eff9470035bb383aa429da3b00e9c0:create

create or replace force editionable view halodb.vw_gom_e2br3_f_r (
    id,
    master_id,
    seq_num,
    revision,
    f_r_1,
    f_r_2_1,
    f_r_2_1_local,
    f_r_2_2a,
    f_r_2_2b,
    f_r_2_2b_soc_code,
    f_r_2_2b_hlgt_code,
    f_r_2_2b_hlt_code,
    f_r_2_2b_pt_code,
    f_r_3_1,
    f_r_3_2,
    f_r_3_3,
    f_r_3_4,
    f_r_3_4_local,
    f_r_4,
    f_r_4_unit,
    f_r_5,
    f_r_5_unit,
    f_r_6,
    f_r_6_local,
    f_r_7,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.seq_num,
        src.revision,
        src.f_r_1,
        src.f_r_2_1,
        src.f_r_2_1_local,   -- B5
        src.f_r_2_2a,
        src.f_r_2_2b,
        src.f_r_2_2b_soc_code,
        src.f_r_2_2b_hlgt_code,
        src.f_r_2_2b_hlt_code,
        src.f_r_2_2b_pt_code,
        src.f_r_3_1,
        src.f_r_3_2,
        src.f_r_3_3,
        src.f_r_3_4,
        src.f_r_3_4_local,   -- B5
        src.f_r_4,
        src.f_r_4_unit,
        src.f_r_5,
        src.f_r_5_unit,
        src.f_r_6,
        src.f_r_6_local,   -- B5
        src.f_r_7,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_f_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

