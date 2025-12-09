create or replace force editionable view halo.vw_lk_mpd_legal_basis (
    lk_mpd_legal_basis_id,
    lk_mpd_legal_basis_code,
    lk_mpd_legal_basis_name
) as
    select
        lv_numval1  lk_mpd_legal_basis_id,
        lv_charval2 lk_mpd_legal_basis_code,
        lv_charval1 lk_mpd_legal_basis_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100573;


-- sqlcl_snapshot {"hash":"66ddffab9ac84d220c3d02f4f98309485245a007","type":"VIEW","name":"VW_LK_MPD_LEGAL_BASIS","schemaName":"HALO","sxml":""}