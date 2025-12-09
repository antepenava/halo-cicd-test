-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976428 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_product_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_product_type.sql:null:340fde918c9bfd51e1b0fac04b2a69926f2858ae:create

create or replace force editionable view interface_datamart.vw_lk_mpd_product_type (
    product_type_id,
    product_type_code,
    product_type_name,
    last_modified_date
) as
    select
        lv_numval1     product_type_id,
        lv_charval2    product_type_code,
        lv_charval1    product_type_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100583;

