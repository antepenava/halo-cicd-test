-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976498 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_sub_group_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_sub_group_type.sql:null:6e96d70648f5bce0fb5d985eafbf845f84ca2aff:create

create or replace force editionable view interface_datamart.vw_lk_mpd_sub_group_type (
    sub_group_type_id,
    sub_group_type_code,
    sub_group_type_name,
    last_modified_date
) as
    select
        lv_numval1     sub_group_type_id,
        lv_charval2    sub_group_type_code,
        lv_charval1    sub_group_type_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100585;

