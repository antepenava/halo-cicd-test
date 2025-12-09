-- liquibase formatted sql
-- changeset HALODB:1764329918703 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_market_date_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_market_date_type.sql:null:7a76c1ffa96123bfb1dd2b24ed526544297d8059:create

create or replace force editionable view halodb.vw_lk_mir_market_date_type (
    lk_mir_market_date_type_id,
    market_date_type_name,
    last_modified
) as
    select
        lk.lv_numval1                            as lk_mir_market_date_type_id,
        lk.lv_charval1                           as market_date_type_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 163
        and lk.entity_id = 1;

