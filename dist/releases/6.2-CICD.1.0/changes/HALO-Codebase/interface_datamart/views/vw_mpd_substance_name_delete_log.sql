-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992884 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_substance_name_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_substance_name_delete_log.sql:null:25ad9710af7382a7eecd0199928e53cbbe9bd059:create

create or replace force editionable view interface_datamart.vw_mpd_substance_name_delete_log (
    pk,
    mpd_substance_name_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_name_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_substance_name_delete_log src;

