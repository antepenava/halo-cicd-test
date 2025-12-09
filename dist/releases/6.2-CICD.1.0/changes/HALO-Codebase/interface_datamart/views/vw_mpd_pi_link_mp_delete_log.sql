-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990363 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_link_mp_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_link_mp_delete_log.sql:null:6df69b52a738ef4efcfa315a1f4e3abce0462aed:create

create or replace force editionable view interface_datamart.vw_mpd_pi_link_mp_delete_log (
    pk,
    mpd_pi_link_mp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_link_mp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_pi_link_mp_delete_log src;

