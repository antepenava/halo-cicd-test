-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993042 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_substance_name_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_substance_name_misspelling_delete_log.sql:null:aee4233db4159ea7157fa35b0540704e42543a43:create

create or replace force editionable view interface_datamart.vw_mpd_substance_name_misspelling_delete_log (
    pk,
    mpd_substance_name_misspelling_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_name_misspelling_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_substance_name_misspelling_delete_log src;

