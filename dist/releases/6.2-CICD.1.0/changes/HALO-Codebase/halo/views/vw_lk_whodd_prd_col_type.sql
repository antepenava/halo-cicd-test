-- liquibase formatted sql
-- changeset HALO:1764329082667 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_whodd_prd_col_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_whodd_prd_col_type.sql:null:00bad9dbf3031a1e4266debaaac11367a4725a0b:create

create or replace force editionable view halo.vw_lk_whodd_prd_col_type (
    col_type_id,
    col_type_description
) as
    select
        lk.lv_numval1                                                                                                                             as
        col_type_id,
        min(lk.lv_charval1) keep(dense_rank first order by lk.nullified_date desc nulls first, lk.last_modified_date desc, lk.lv_createtime
        desc) as col_type_description
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 116931
    group by
        lk.lv_numval1;

