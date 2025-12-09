-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975285 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_similar_variant.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_similar_variant.sql:null:628bc795c7a989361b53ba8af5d195479acc6eae:create

create or replace force editionable view interface_datamart.vw_lk_mir_similar_variant (
    similar_variant_id,
    similar_variant_desc,
    last_modified_date
) as
    select
        lv_numval1                         similar_variant_id,
        lv_charval1                        similar_variant_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 183;

