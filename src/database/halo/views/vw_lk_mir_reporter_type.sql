create or replace force editionable view halo.vw_lk_mir_reporter_type (
    reporter_type_id,
    reporter_type_name,
    last_modified
) as
    select
        lv_numval1                         reporter_type_id,
        lv_charval1                        reporter_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 173;


-- sqlcl_snapshot {"hash":"108d89c70afa523164ca0cd08f68f895969cd3ac","type":"VIEW","name":"VW_LK_MIR_REPORTER_TYPE","schemaName":"HALO","sxml":""}