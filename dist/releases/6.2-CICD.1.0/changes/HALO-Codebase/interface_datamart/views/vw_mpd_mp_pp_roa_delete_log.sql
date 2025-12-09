-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989583 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_pp_roa_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_pp_roa_delete_log.sql:null:a8ec84072f5fac4b5c8915ed0c2de4d9f25d4214:create

create or replace force editionable view interface_datamart.vw_mpd_mp_pp_roa_delete_log (
    pk,
    mpd_mp_pp_roa_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_pp_roa_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_pp_roa_delete_log src;

