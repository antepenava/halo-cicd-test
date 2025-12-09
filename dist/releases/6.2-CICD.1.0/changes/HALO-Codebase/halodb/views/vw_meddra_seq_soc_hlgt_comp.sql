-- liquibase formatted sql
-- changeset HALODB:1764329924592 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_soc_hlgt_comp.sql:null:9d18df9e1ad129cf6fa993bafea0a4ab6a8d58a8:create

create or replace force editionable view halodb.vw_meddra_seq_soc_hlgt_comp (
    meddra_seq_soc_hlgt_comp_id,
    meddra_version,
    language_code,
    s_h_version_date,
    s_h_action_code,
    s_h_mod_fld_num,
    soc_code,
    hlgt_code,
    last_modified_date
) as
    select
        src.meddra_seq_soc_hlgt_comp_id,
        src.meddra_version,
        src.language_code,
        src.s_h_version_date,
        src.s_h_action_code,
        src.s_h_mod_fld_num,
        src.soc_code,
        src.hlgt_code,
        src.last_modified_date
    from
        halodb.meddra_seq_soc_hlgt_comp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

