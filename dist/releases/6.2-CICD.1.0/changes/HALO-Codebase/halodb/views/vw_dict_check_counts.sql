-- liquibase formatted sql
-- changeset HALODB:1764329885126 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_dict_check_counts.sql
-- sqlcl_snapshot src/database/halodb/views/vw_dict_check_counts.sql:null:97d0f843b04f88fc57ad02085cbd0d48f3a8054b:create

create or replace force editionable view halodb.vw_dict_check_counts (
    lang_code,
    dictionary,
    table_name,
    version,
    cnt,
    last_modified_date,
    nullified_date,
    entity_id,
    rid
) as
    select
        lk.lv_charval3 as lang_code,
        lk.lv_charval1 as dictionary,
        lk.lv_charval4 as table_name,
        lk.lv_charval2 as version,
        lk.lv_numval1  as cnt,
        lk.last_modified_date,
        lk.nullified_date,
        lk.entity_id,
        lk.rowid       as rid
    from
        halodb.gom_lv lk
    where
        lk.lv_refid = 911
--and    LK.LV_CHARVAL1 LIKE 'WHODD%'
    order by
        lk.lv_charval1,
        lk.lv_charval4;

