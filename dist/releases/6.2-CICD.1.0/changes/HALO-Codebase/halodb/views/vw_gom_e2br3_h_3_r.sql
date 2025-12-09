-- liquibase formatted sql
-- changeset HALODB:1764329897867 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_h_3_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_h_3_r.sql:null:03aedd58f702a55ea7bd9d87d47a8ded42a786fb:create

create or replace force editionable view halodb.vw_gom_e2br3_h_3_r (
    id,
    master_id,
    revision,
    seq_num,
    h_3_r_1a,
    h_3_r_1b,
    h_3_r_1b_soc_code,
    h_3_r_1b_hlgt_code,
    h_3_r_1b_hlt_code,
    h_3_r_1b_pt_code,
    h_3_r_1b_llt_code,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.h_3_r_1a,
        src.h_3_r_1b,
        src.h_3_r_1b_soc_code,   -- B5
        src.h_3_r_1b_hlgt_code,   -- B5
        src.h_3_r_1b_hlt_code,   -- B5
        src.h_3_r_1b_pt_code,   -- B5
        src.h_3_r_1b_llt_code,   -- B5
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_h_3_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

