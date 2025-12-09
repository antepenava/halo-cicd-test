-- liquibase formatted sql
-- changeset HALODB:1764329921070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_org_type_ext.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_org_type_ext.sql:null:bcb43dbe9beb9df68c57b2783e44a54b4f750cb2:create

create or replace force editionable view halodb.vw_lk_org_type_ext (
    pk,
    org_type_id,
    org_type_name,
    factory_flag
) as
    select
        lk.lv_id         as pk,
        lk.lv_numval1    as org_type_id,
        lk.lv_charval1   as org_type_name,
        lk.lv_is_factory as factory_flag
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 10
        and lk.lv_numval2 = 1282
        and lk.entity_id = 1;

