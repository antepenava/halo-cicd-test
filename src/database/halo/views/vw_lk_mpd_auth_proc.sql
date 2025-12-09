create or replace force editionable view halo.vw_lk_mpd_auth_proc (
    lk_mir_nom_code_sys_id,
    code,
    description,
    todo
) as
    select
        lv_numval1  lk_mir_nom_code_sys_id,
        lv_charval2 code,
        lv_charval1 description,
        lv_numval2  todo
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 162;


-- sqlcl_snapshot {"hash":"904390e90cfa983872ebef6a4a1a392c1c6f7f6c","type":"VIEW","name":"VW_LK_MPD_AUTH_PROC","schemaName":"HALO","sxml":""}