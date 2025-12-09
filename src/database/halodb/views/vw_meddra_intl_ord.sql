create or replace force editionable view halodb.vw_meddra_intl_ord (
    meddra_intl_ord_id,
    meddra_version,
    language_code,
    intl_ord_code,
    soc_code,
    comment_intl_ord,
    last_modified_date
) as
    select
        src.meddra_intl_ord_id,
        src.meddra_version,
        src.language_code,
        src.intl_ord_code,
        src.soc_code,
        src.comment_intl_ord,
        src.last_modified_date
    from
        halodb.meddra_intl_ord src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"703d9bbeec01e7dc2aa4411702be1fb0f693e859","type":"VIEW","name":"VW_MEDDRA_INTL_ORD","schemaName":"HALODB","sxml":""}