-- liquibase formatted sql
-- changeset HALO:1764329080818 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_similar_variant.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_similar_variant.sql:null:742009a8ab6e6951feeedaf8d8403c34660b7f7a:create

create or replace force editionable view halo.vw_lk_mir_similar_variant (
    similar_variant_id,
    similar_variant_desc,
    last_modified
) as
    select
        lv_numval1                         similar_variant_id,
        lv_charval1                        similar_variant_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 183;

