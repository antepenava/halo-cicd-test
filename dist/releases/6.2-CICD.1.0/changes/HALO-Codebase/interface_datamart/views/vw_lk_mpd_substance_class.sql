-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976630 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_substance_class.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_substance_class.sql:null:644033c7c744e9c26116918135145da3c002a67d:create

create or replace force editionable view interface_datamart.vw_lk_mpd_substance_class (
    substance_class_id,
    substance_class_code,
    substance_class_name,
    last_modified_date
) as
    select
        lv_numval1     substance_class_id,
        lv_charval2    substance_class_code,
        lv_charval1    substance_class_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100575;

