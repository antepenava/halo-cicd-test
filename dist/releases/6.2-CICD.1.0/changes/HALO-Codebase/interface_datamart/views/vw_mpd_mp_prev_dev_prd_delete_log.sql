-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989708 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_prev_dev_prd_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_prev_dev_prd_delete_log.sql:null:178fcc1bbf87bf4041474ec29e2d8c3cb3f26f01:create

create or replace force editionable view interface_datamart.vw_mpd_mp_prev_dev_prd_delete_log (
    pk,
    mpd_mp_prev_dev_prd_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_prev_dev_prd_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_prev_dev_prd_delete_log src;

