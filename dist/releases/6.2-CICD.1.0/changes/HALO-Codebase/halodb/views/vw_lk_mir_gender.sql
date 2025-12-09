-- liquibase formatted sql
-- changeset HALODB:1764329918408 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_gender.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_gender.sql:null:1c2435e96d0c8b8bf29bdd21b00c707c3f8183bf:create

create or replace force editionable view halodb.vw_lk_mir_gender (
    gender_id,
    gender_name,
    last_modified
) as
    select
        lk.lv_numval1                            as gender_id,
        lk.lv_charval1                           as gender_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 185
        and lk.entity_id = 1;

