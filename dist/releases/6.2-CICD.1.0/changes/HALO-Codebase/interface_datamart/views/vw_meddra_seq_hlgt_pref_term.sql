-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980379 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_seq_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_seq_hlgt_pref_term.sql:null:76db7eb4f43ad13ea4ccb76dcfec8b4a48def437:create

create or replace force editionable view interface_datamart.vw_meddra_seq_hlgt_pref_term (
    meddra_seq_hlgt_pref_term_id,
    meddra_version,
    language_code,
    hlgt_version_date,
    hlgt_action_code,
    hlgt_mod_fld_num,
    hlgt_code,
    hlgt_name,
    primary_soc_code,
    hlgt_whoart_code,
    hlgt_harts_code,
    hlgt_costart_sym,
    hlgt_icd9_code,
    hlgt_icd9cm_code,
    hlgt_icd10_code,
    hlgt_jart_code,
    hlgt_name_simplified,
    comment_seq_hlgt_pref_term,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_seq_hlgt_pref_term_id,
        src.meddra_version,
        src.language_code,
        src.hlgt_version_date,
        src.hlgt_action_code,
        src.hlgt_mod_fld_num,
        src.hlgt_code,
        src.hlgt_name,
        src.primary_soc_code,
        src.hlgt_whoart_code,
        src.hlgt_harts_code,
        src.hlgt_costart_sym,
        src.hlgt_icd9_code,
        src.hlgt_icd9cm_code,
        src.hlgt_icd10_code,
        src.hlgt_jart_code,
        src.hlgt_name_simplified,
        src.comment_seq_hlgt_pref_term,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_seq_hlgt_pref_term src;

