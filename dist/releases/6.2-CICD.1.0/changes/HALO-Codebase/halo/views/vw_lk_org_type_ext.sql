-- liquibase formatted sql
-- changeset HALO:1764329082344 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_org_type_ext.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_org_type_ext.sql:null:919a56d1716898c1fed18cca617b7f0ff685aa70:create

create or replace force editionable view halo.vw_lk_org_type_ext (
    pk,
    org_type_id,
    org_type_name,
    factory_flag
) as
    select
        lv_id         pk,
        lv_numval1    org_type_id,
        lv_charval1   org_type_name,
        lv_is_factory factory_flag
    from
        halo.gom_lv
    where
            lv_refid = 10
        and lv_numval2 = 1282;

