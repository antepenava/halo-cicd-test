create or replace force editionable view halo.vw_lk_whodd_prd_col_category (
    col_category_id,
    col_category_description
) as
    select
        lk.lv_numval1                                                                                                                             as
        col_category_id,
        min(lk.lv_charval1) keep(dense_rank first order by lk.nullified_date desc nulls first, lk.last_modified_date desc, lk.lv_createtime
        desc) as col_category_description
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 115434   -- Category
    group by
        lk.lv_numval1;


-- sqlcl_snapshot {"hash":"cf58810880b21df7c0976edda6cad1ad9da914e6","type":"VIEW","name":"VW_LK_WHODD_PRD_COL_CATEGORY","schemaName":"HALO","sxml":""}