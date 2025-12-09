-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988572 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_license_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_license_delete_log.sql:null:5d8e2cf78da03c38472005786d87b71c4ea56edc:create

create or replace force editionable view interface_datamart.vw_mpd_mp_license_delete_log (
    pk,
    mpd_mp_license_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_license_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_license_delete_log src;

