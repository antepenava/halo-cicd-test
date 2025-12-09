-- liquibase formatted sql
-- changeset HALO:1764329082258 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_org_name_suffix.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_org_name_suffix.sql:null:04ce27e15689df9cd8d1c521474b627195c9d23a:create

create or replace force editionable view halo.vw_lk_org_name_suffix (
    lk_org_name_suffix_id,
    lk_org_name_suffix_token
) as
    select
        lv_numval1  lk_org_name_suffix_id,
        lv_charval1 lk_org_name_suffix_token
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100600;

