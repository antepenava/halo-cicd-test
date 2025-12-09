-- liquibase formatted sql
-- changeset HALODB:1764329919257 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_similar_variant.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_similar_variant.sql:null:4d9185ad4c571fda8d16cb8fa03104fcaebb2f4c:create

create or replace force editionable view halodb.vw_lk_mir_similar_variant (
    similar_variant_id,
    similar_variant_desc,
    last_modified
) as
    select
        lk.lv_numval1                            as similar_variant_id,
        lk.lv_charval1                           as similar_variant_desc,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 183
        and lk.entity_id = 1;

