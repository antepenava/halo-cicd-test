-- liquibase formatted sql
-- changeset HALO:1764329048363 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_dataelements.sql
-- sqlcl_snapshot src/database/halo/views/view_dataelements.sql:null:8a04ee30286b6b7f32308dc2d14d00707e7c56c6:create

create or replace force editionable view halo.view_dataelements (
    unique_element_name,
    elementname,
    description,
    tablename,
    columnname,
    iskey,
    isrevision,
    filter,
    hide,
    threshold,
    confidence_threshold
) as
    select
        nvl(lv_charval3, lv_charval1) unique_elementname,
        lv_charval1                   elementname,
        lv_charval2                   description,
        lv_charval5                   tablename,
        lv_charval6                   columnname,
        nvl(lv_numval2, 0)            iskey,
        nvl(lv_charval4, 0)           isrevision,
        lv_charval7                   filter,
        nvl(lv_numval2, 0)            hide,
        nvl(lv_numval3, 0)            threshold,
        nvl(lv_numval4, 0)            confidence_threshold
    from
        gom_lv
    where
        lv_refid = 103;

