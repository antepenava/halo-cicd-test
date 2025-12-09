-- liquibase formatted sql
-- changeset HALO:1764329078870 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_adr_report_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_adr_report_type.sql:null:5b68954dd15ad55e8997d9213524a4a5c35cbb36:create

create or replace force editionable view halo.vw_lk_adr_report_type (
    code,
    coding_scope,
    description
) as
    select
        lv_numval1  code,
        lv_numval2  coding_scope,
        lv_charval1 description
    from
        halo.gom_lv
    where
        lv_refid = 500
    order by
        lv_sortorder,
        lv_numval1,
        lv_numval2,
        upper(lv_charval1);

