-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976095 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_device_reg_status.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_device_reg_status.sql:null:f1281e0e6ac67f349327656ce37fc8c8c6dbd171:create

create or replace force editionable view interface_datamart.vw_lk_mpd_device_reg_status (
    device_reg_status_id,
    device_reg_status_code,
    device_reg_status_name,
    last_modified_date
) as
    select
        src.lk_mpd_device_reg_status_id as device_reg_status_id,
        src.device_reg_status_code      as device_reg_status_code,
        src.device_reg_status_name      as device_reg_status_name,
   --SRC.LV_NUMVAL2                  AS
        src.last_modified_date          as last_modified_date
    from
        halodb.vw_lk_mpd_device_reg_status src;

