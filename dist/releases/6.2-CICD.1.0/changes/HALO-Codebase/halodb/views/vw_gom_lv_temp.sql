-- liquibase formatted sql
-- changeset HALODB:1764329901390 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_lv_temp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_lv_temp.sql:null:f05af0e1a1a07a91a60190e88241e2a1937ba31b:create

create or replace force editionable view halodb.vw_gom_lv_temp (
    gom_lv_temp_id,
    lv_id,
    lv_refname,
    lv_refid,
    lv_numval1,
    lv_numval2,
    lv_numval3,
    lv_numval4,
    lv_charval1,
    lv_charval2,
    lv_charval3,
    lv_charval4,
    lv_charval5,
    lv_charval6,
    lv_charval7,
    lv_dateval1,
    lv_dateval2,
    lv_sortorder,
    lv_limit_to_process,
    lv_limit_to_group,
    lv_factorylocked,
    lv_is_factory,
    lv_requirement,
    lv_createtime,
    lv_lastchanged,
    nullified_date,
    entity_specific,
    enviroment_specific,
    block_distribution,
    last_modified_date,
    entity_id
) as
    select
        src.gom_lv_temp_id,
        src.lv_id,
        src.lv_refname,
        src.lv_refid,
        src.lv_numval1,
        src.lv_numval2,
        src.lv_numval3,
        src.lv_numval4,
   --SRC.LV_NUMVAL5,
   --SRC.LV_NUMVAL6,
        src.lv_charval1,
        src.lv_charval2,
        src.lv_charval3,
        src.lv_charval4,
        src.lv_charval5,
        src.lv_charval6,
        src.lv_charval7,
   --SRC.LV_CHARVAL8,
   --SRC.LV_CHARVAL9,
        src.lv_dateval1,
        src.lv_dateval2,
        src.lv_sortorder,
        src.lv_limit_to_process,
        src.lv_limit_to_group,
        src.lv_factorylocked,
        src.lv_is_factory,
        src.lv_requirement,
        src.lv_createtime,
        src.lv_lastchanged,
        src.nullified_date,
        src.entity_specific,
        src.enviroment_specific,
        src.block_distribution,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_lv_temp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

