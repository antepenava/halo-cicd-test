-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974512 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_gender.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_gender.sql:null:95cd2486aa1395c0cc65608b061b29f6f1285ad8:create

create or replace force editionable view interface_datamart.vw_lk_mir_gender (
    gender_id,
    gender_description,
    last_modified_date
) as
    select
        lv_numval1                         gender_id,
        lv_charval1                        gender_description,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 185;

