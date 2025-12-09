-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975414 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_yesno_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_yesno_type.sql:null:63f142ab73e179b2f16384946623ec5e6cc1538c:create

create or replace force editionable view interface_datamart.vw_lk_mir_yesno_type (
    yesno_type_id,
    yesno_type_code,
    yesno_type_name,
    last_modified_date
) as
    select
        lv_numval1                         yesno_type_id,
        lv_charval2                        yesno_type_code,
        lv_charval1                        yesno_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 179;

