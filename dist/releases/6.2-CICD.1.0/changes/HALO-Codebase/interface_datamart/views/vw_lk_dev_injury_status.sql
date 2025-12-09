-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973574 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_dev_injury_status.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_dev_injury_status.sql:null:15ba2e5be763ecfe4d339a71f22ec4029252c1bf:create

create or replace force editionable view interface_datamart.vw_lk_dev_injury_status (
    injury_status_id,
    injury_status_name,
    last_modified
) as
    select
        lv_numval1                         injury_status_id,
        lv_charval1                        injury_status_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 181;

