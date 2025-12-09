-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975689 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_auth_status.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_auth_status.sql:null:3e90f496aa3d129f6d91ac3bcc4fa6fa43d04349:create

create or replace force editionable view interface_datamart.vw_lk_mpd_auth_status (
    auth_status_id,
    auth_status_code,
    auth_status_name,
    auth_status_valid_ma,
    last_modified_date
) as
    select
        src.lk_mpd_auth_status_id       auth_status_id,
        src.lk_mpd_auth_status_code     auth_status_code,
        src.lk_mpd_auth_status_name     auth_status_name,
        src.lk_mpd_auth_status_valid_ma auth_status_valid_ma,
        src.last_modified_date          last_modified_date
    from
        halodb.vw_lk_mpd_auth_status src;

