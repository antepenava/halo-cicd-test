create or replace force editionable view interface_datamart.vw_lk_mpd_legal_basis (
    legal_basis_id,
    legal_basis_code,
    legal_basis_name,
    last_modified_date
) as
    select
        src.lk_mpd_legal_basis_id   as legal_basis_id,
        src.lk_mpd_legal_basis_code as legal_basis_code,
        src.lk_mpd_legal_basis_name as legal_basis_name,
        src.last_modified_date      as last_modified_date
    from
        halodb.vw_lk_mpd_legal_basis src;


-- sqlcl_snapshot {"hash":"659e417f9ad3ea4c43121e98d24d58a13771a805","type":"VIEW","name":"VW_LK_MPD_LEGAL_BASIS","schemaName":"INTERFACE_DATAMART","sxml":""}