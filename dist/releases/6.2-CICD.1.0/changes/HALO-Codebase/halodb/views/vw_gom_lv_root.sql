-- liquibase formatted sql
-- changeset HALODB:1764329901273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_lv_root.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_lv_root.sql:null:388b052c669860798aec48f809e3a87613e3b289:create

create or replace force editionable view halodb.vw_gom_lv_root (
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
    entity_specific,
    enviroment_specific,
    block_distribution,
    lv_createtime,
    lv_lastchanged,
    nullified_date,
    last_modified_date
) as
    select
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
        entity_specific,
        enviroment_specific,
        block_distribution,
        lv_createtime,
        lv_lastchanged,
        nullified_date,
        last_modified_date
    from
        halodb.gom_lv lk
    where
        lk.entity_id = 1;

