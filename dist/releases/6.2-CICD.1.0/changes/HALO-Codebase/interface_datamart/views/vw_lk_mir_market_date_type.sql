-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974715 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_market_date_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_market_date_type.sql:null:722517b94cd08e0ed5617751711e4c7bfdaede4b:create

create or replace force editionable view interface_datamart.vw_lk_mir_market_date_type (
    market_date_type_id,
    market_date_type_name,
    last_modified_date
) as
    select
        lv_numval1                         market_date_type_id,
        lv_charval1                        market_date_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 163;

