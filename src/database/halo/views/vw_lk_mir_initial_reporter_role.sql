create or replace force editionable view halo.vw_lk_mir_initial_reporter_role (
    initial_reporter_role_id,
    initial_reporter_role_name,
    last_modified
) as
    select
        lv_numval1                         initial_reporter_role_id,
        lv_charval1                        initial_reporter_role_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 186;


-- sqlcl_snapshot {"hash":"2146f9a390ed7b2f645c946c1f29ed5b65858c66","type":"VIEW","name":"VW_LK_MIR_INITIAL_REPORTER_ROLE","schemaName":"HALO","sxml":""}