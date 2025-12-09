-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988062 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_atc_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_atc_delete_log.sql:null:81e913621cc4bce7ea02f3249acf3697bd395443:create

create or replace force editionable view interface_datamart.vw_mpd_mp_atc_delete_log (
    pk,
    mpd_mp_atc_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_atc_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_atc_delete_log src;

