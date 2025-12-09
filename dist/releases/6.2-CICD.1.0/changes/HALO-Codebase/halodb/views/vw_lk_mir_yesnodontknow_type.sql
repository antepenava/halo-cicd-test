-- liquibase formatted sql
-- changeset HALODB:1764329919461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_yesnodontknow_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_yesnodontknow_type.sql:null:3d165b6b4e75238cc70d8b31152f08213fd5ad9e:create

create or replace force editionable view halodb.vw_lk_mir_yesnodontknow_type (
    yesnodontknow_type_id,
    yesnodontknow_type_code,
    yesnodontknow_type_name,
    last_modified
) as
    select
        lk.lv_numval1                            as yesnodontknow_type_id,
        lk.lv_charval2                           as yesnodontknow_type_code,
        lk.lv_charval1                           as yesnodontknow_type_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 180
        and lk.entity_id = 1;

