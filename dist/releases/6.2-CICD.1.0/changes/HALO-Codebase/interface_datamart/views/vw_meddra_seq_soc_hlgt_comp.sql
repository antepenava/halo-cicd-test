-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980875 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_seq_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_seq_soc_hlgt_comp.sql:null:ac1128780d73425ee69c9f4edc419f149d9cf498:create

create or replace force editionable view interface_datamart.vw_meddra_seq_soc_hlgt_comp (
    meddra_seq_soc_hlgt_comp_id,
    meddra_version,
    language_code,
    s_h_version_date,
    s_h_action_code,
    s_h_mod_fld_num,
    soc_code,
    hlgt_code,
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_seq_soc_hlgt_comp src;

