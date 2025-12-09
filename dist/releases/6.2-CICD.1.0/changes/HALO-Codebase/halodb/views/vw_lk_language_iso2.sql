-- liquibase formatted sql
-- changeset HALODB:1764329917530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_language_iso2.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_language_iso2.sql:null:7be0c5b49c61f134724e6b6dfb7cf96d97f27a96:create

create or replace force editionable view halodb.vw_lk_language_iso2 (
    a,
    b
) as
    select
        lk.lv_charval2
        || ' ('
        || lk.lv_charval1
        || ')'         a,
        lk.lv_charval1 b
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 521
        and lk.entity_id = 1;

