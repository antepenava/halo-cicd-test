-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976018 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_concentration_unit.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_concentration_unit.sql:null:dd0237ad2eb2acda597cb39af7841ee8859102bc:create

create or replace force editionable view interface_datamart.vw_lk_mpd_concentration_unit (
    concentration_unit_id,
    concentration_unit_code,
    concentration_unit_symbol,
    concentration_unit_name,
    last_modified_date
) as
    select
        src.lk_mpd_concentration_unit_id     as concentration_unit_id,
        src.lk_mpd_concentration_unit_code   as concentration_unit_code,
        src.lk_mpd_concentration_unit_symbol as concentration_unit_symbol,
        src.lk_mpd_concentration_unit_name   as concentration_unit_name,
        src.last_modified_date               as last_modified_date
    from
        halodb.vw_lk_mpd_concentration_unit src;

