-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976566 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_sub_name_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_sub_name_type.sql:null:63b4dec13beba2db350bad57e6d67f78544b0bcc:create

create or replace force editionable view interface_datamart.vw_lk_mpd_sub_name_type (
    sub_name_type_id,
    sub_name_type_code,
    sub_name_type_name,
    last_modified_date
) as
    select
        lv_numval1     sub_name_type_id,
        lv_charval2    sub_name_type_code,
        lv_charval1    sub_name_type_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100586;

