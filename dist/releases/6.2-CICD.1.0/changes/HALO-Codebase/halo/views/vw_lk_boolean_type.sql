-- liquibase formatted sql
-- changeset HALO:1764329078925 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_boolean_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_boolean_type.sql:null:e2fe3aca051f7a62c0280af3f874cbfca3d5510d:create

create or replace force editionable view halo.vw_lk_boolean_type (
    lk_boolean_type_id,
    lk_boolean_code,
    lk_boolean_name
) as
    select
        lv_numval1  lk_boolean_type_id,
        lv_charval2 lk_boolean_code,
        lv_charval1 lk_boolean_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100587;

