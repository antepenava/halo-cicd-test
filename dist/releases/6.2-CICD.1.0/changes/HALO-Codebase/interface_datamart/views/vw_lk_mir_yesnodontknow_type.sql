-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975477 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_yesnodontknow_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_yesnodontknow_type.sql:null:f6b41250d4b0eca725fb7d556bb1dd11b9ce494b:create

create or replace force editionable view interface_datamart.vw_lk_mir_yesnodontknow_type (
    yesnodontknow_type_id,
    yesnodontknow_type_code,
    yesnodontknow_type_name,
    last_modified_date
) as
    select
        lv_numval1                         yesnodontknow_type_id,
        lv_charval2                        yesnodontknow_type_code,
        lv_charval1                        yesnodontknow_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 180;

