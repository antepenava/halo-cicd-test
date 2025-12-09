create or replace force editionable view halodb.vw_meddra_seq_intl_ord (
    meddra_seq_intl_ord_id,
    meddra_version,
    language_code,
    intl_ord_version_date,
    intl_ord_action_code,
    intl_ord_mod_fld_num,
    intl_ord_code,
    soc_code,
    comment_seq_intl_ord,
    last_modified_date
) as
    select
        src.meddra_seq_intl_ord_id,
        src.meddra_version,
        src.language_code,
        src.intl_ord_version_date,
        src.intl_ord_action_code,
        src.intl_ord_mod_fld_num,
        src.intl_ord_code,
        src.soc_code,
        src.comment_seq_intl_ord,
        src.last_modified_date
    from
        halodb.meddra_seq_intl_ord src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"2a8cabd6824f07fd274abd3d56645443c46def8e","type":"VIEW","name":"VW_MEDDRA_SEQ_INTL_ORD","schemaName":"HALODB","sxml":""}