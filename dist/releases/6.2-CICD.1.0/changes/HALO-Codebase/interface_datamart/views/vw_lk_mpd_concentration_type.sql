-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975944 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_concentration_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_concentration_type.sql:null:d9863bb9360d59432eedb57fadd843fcb90c8de8:create

create or replace force editionable view interface_datamart.vw_lk_mpd_concentration_type (
    concentration_type_id,
    concentration_type_code,
    concentration_type_name,
    last_modified_date
) as
    select
        src.concentration_type_id,
        src.concentration_type_code,
        src.concentration_type_name,
        src.last_modified_date
    from
        halodb.vw_lk_mpd_concentration_type src;

