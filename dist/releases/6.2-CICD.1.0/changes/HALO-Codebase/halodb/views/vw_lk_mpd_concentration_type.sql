-- liquibase formatted sql
-- changeset HALODB:1764329919968 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_concentration_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_concentration_type.sql:null:8e13dbe0329b1d7a96986b0509053ab7a951b4bd:create

create or replace force editionable view halodb.vw_lk_mpd_concentration_type (
    concentration_type_id,
    concentration_type_code,
    concentration_type_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as concentration_type_id,
        lk.lv_charval2        as concentration_type_code,
        lk.lv_charval1        as concentration_type_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100578
        and lk.entity_id = 1;

