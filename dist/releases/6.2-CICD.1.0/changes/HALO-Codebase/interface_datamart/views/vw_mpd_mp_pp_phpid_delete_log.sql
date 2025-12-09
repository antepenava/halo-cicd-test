-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989460 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_pp_phpid_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_pp_phpid_delete_log.sql:null:59c7eb4337df1572969bc1b59d7e2dd1a0175439:create

create or replace force editionable view interface_datamart.vw_mpd_mp_pp_phpid_delete_log (
    pk,
    mpd_mp_pp_phpid_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_pp_phpid_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_pp_phpid_delete_log src;

