create or replace force editionable view interface_datamart.vw_meddra_seq_hlt_pref_comp (
    meddra_seq_hlt_pref_comp_id,
    meddra_version,
    language_code,
    h_p_version_date,
    h_p_action_code,
    h_p_mod_fld_num,
    hlt_code,
    pt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_seq_hlt_pref_comp_id,
        src.meddra_version,
        src.language_code,
        src.h_p_version_date,
        src.h_p_action_code,
        src.h_p_mod_fld_num,
        src.hlt_code,
        src.pt_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_seq_hlt_pref_comp src;


-- sqlcl_snapshot {"hash":"93a60f4e274ac7de37525d4127341f5c54f16215","type":"VIEW","name":"VW_MEDDRA_SEQ_HLT_PREF_COMP","schemaName":"INTERFACE_DATAMART","sxml":""}