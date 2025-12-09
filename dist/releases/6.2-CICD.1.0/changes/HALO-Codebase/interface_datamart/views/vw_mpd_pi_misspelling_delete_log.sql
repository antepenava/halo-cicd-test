-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990505 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_misspelling_delete_log.sql:null:329079ee5080d77646c12b3407a2ddcb4426f7bf:create

create or replace force editionable view interface_datamart.vw_mpd_pi_misspelling_delete_log (
    pk,
    mpd_pi_misspelling_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_misspelling_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_pi_misspelling_delete_log src;

