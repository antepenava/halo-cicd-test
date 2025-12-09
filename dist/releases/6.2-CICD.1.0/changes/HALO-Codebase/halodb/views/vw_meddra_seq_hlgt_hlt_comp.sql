-- liquibase formatted sql
-- changeset HALODB:1764329924171 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_hlgt_hlt_comp.sql:null:e84d60bea6d6c64777a84512af50f2bcc81fbb04:create

create or replace force editionable view halodb.vw_meddra_seq_hlgt_hlt_comp (
    meddra_seq_hlgt_hlt_comp_id,
    meddra_version,
    language_code,
    h_h_version_date,
    h_h_action_code,
    h_h_mod_fld_num,
    hlgt_code,
    hlt_code,
    last_modified_date
) as
    select
        src.meddra_seq_hlgt_hlt_comp_id,
        src.meddra_version,
        src.language_code,
        src.h_h_version_date,
        src.h_h_action_code,
        src.h_h_mod_fld_num,
        src.hlgt_code,
        src.hlt_code,
        src.last_modified_date
    from
        halodb.meddra_seq_hlgt_hlt_comp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

