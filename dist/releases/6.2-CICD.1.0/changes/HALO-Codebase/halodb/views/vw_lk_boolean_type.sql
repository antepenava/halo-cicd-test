-- liquibase formatted sql
-- changeset HALODB:1764329917389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_boolean_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_boolean_type.sql:null:c4fef2d6aa9e74da4602ad37309e72000111596b:create

create or replace force editionable view halodb.vw_lk_boolean_type (
    lk_boolean_type_id,
    lk_boolean_code,
    lk_boolean_name,
    last_modified_date
) as
    select
        src.lv_numval1         lk_boolean_type_id,
        src.lv_charval2        lk_boolean_code,
        src.lv_charval1        lk_boolean_name,
        src.last_modified_date as last_modified_date
    from
        halodb.vw_gom_lv src
    where
            src.lv_refid = 100587
        and src.entity_id = 1;

