-- liquibase formatted sql
-- changeset HALODB:1764329900160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_lv.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_lv.sql:null:8ed503cdc2dd4d0df7b2d2b04a295d2c2dc1dd6b:create

create or replace force editionable view halodb.vw_gom_lv (
    lv_id,
    lv_lastchanged,
    lv_refname,
    lv_refid,
    lv_language_code,
    lv_numval1,
    lv_numval2,
    lv_numval3,
    lv_numval4,
    lv_numval5,
    lv_numval6,
    lv_charval1,
    lv_charval2,
    lv_charval3,
    lv_charval4,
    lv_charval5,
    lv_charval6,
    lv_charval7,
    lv_charval8,
    lv_charval9,
    lv_dateval1,
    lv_dateval2,
    lv_sortorder,
    lv_createtime,
    lv_limit_to_process,
    lv_limit_to_group,
    lv_factorylocked,
    lv_is_factory,
    lv_requirement,
    entity_specific,
    enviroment_specific,
    block_distribution,
    nullified_date,
    last_modified_date,
    entity_id
) as
    select
   --SRC.GOM_LV_ID,
        src.lv_id,
        src.lv_lastchanged,
        src.lv_refname,
        src.lv_refid,
        src.lv_language_code,
        src.lv_numval1,
        src.lv_numval2,
        src.lv_numval3,
        src.lv_numval4,
        src.lv_numval5,
        src.lv_numval6,
        src.lv_charval1,
        src.lv_charval2,
        src.lv_charval3,
        src.lv_charval4,
        src.lv_charval5,
        src.lv_charval6,
        src.lv_charval7,
        src.lv_charval8,
        src.lv_charval9,
        src.lv_dateval1,
        src.lv_dateval2,
        src.lv_sortorder,
        src.lv_createtime,
        src.lv_limit_to_process,
        src.lv_limit_to_group,
        src.lv_factorylocked,
        src.lv_is_factory,
        src.lv_requirement,
        src.entity_specific,
        src.enviroment_specific,
        src.block_distribution,
        src.nullified_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_lv src
    where
        ( src.entity_id = 1
          and nvl(src.entity_specific, 0) = 0
          or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )
        and src.nullified_date is null;

