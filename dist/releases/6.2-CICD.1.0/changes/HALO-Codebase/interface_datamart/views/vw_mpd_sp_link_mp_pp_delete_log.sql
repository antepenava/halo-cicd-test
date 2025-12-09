-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991311 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_sp_link_mp_pp_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_sp_link_mp_pp_delete_log.sql:null:15c536035edece64b4004cfe7f298bfeb03a58b4:create

create or replace force editionable view interface_datamart.vw_mpd_sp_link_mp_pp_delete_log (
    pk,
    mpd_sp_link_mp_pp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_link_mp_pp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sp_link_mp_pp_delete_log src;

