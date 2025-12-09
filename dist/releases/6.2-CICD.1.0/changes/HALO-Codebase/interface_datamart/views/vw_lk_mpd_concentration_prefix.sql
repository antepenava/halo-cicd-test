-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975885 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_concentration_prefix.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_concentration_prefix.sql:null:82c447316bd4b47a4039b325b9b64adc417f0f23:create

create or replace force editionable view interface_datamart.vw_lk_mpd_concentration_prefix (
    concentration_prefix_id,
    concentration_prefix_code,
    concentration_prefix_name,
    last_modified_date
) as
    select
        lk_mpd_concentration_prefix_id   as concentration_prefix_id,
        lk_mpd_concentration_prefix_code as concentration_prefix_code,
        lk_mpd_concentration_prefix_name as concentration_prefix_name,
        last_modified_date               as last_modified_date
    from
        halodb.vw_lk_mpd_concentration_prefix src;

