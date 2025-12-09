-- liquibase formatted sql
-- changeset HALODB:1764329892030 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dupl_config.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dupl_config.sql:null:87d70d4dcb2eab562e61d36ed8be925b172c8ffe:create

create or replace force editionable view halodb.vw_gom_dupl_config (
    lv_id,
    lv_refid,
    lv_numval1,
    lv_numval2,
    lv_numval3,
    lv_charval1,
    lv_charval2,
    lv_charval3,
    lv_charval4,
    lv_charval5,
    count,
    lv_language_code,
    entity_id
) as
    select
        lv_id,
        lv_refid,
        lv_numval1,
        lv_numval2,
        lv_numval3,
        lv_charval1,
        lv_charval2,
        lv_charval3,
        lv_charval4,
        lv_charval5,
        count,
        lv_language_code,
        entity_id
    from
        halodb.gom_dupl_config src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

