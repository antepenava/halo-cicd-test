-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989519 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_pp_roa.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_pp_roa.sql:null:494ffb9fe772525ad31001e0c1a292d3362929b4:create

create or replace force editionable view interface_datamart.vw_mpd_mp_pp_roa (
    mpd_mp_pp_roa_id,
    mpd_mp_pp_id,
    mpd_st_admin_route_id,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_pp_roa_id,
        src.mpd_mp_pp_id,
        src.mpd_st_admin_route_id,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_pp_roa src;

