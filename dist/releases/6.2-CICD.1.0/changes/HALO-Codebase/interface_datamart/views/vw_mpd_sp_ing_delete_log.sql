-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991181 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_sp_ing_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_sp_ing_delete_log.sql:null:b29c89321bbc73bd23b3dcc870b667c1e3cdddf0:create

create or replace force editionable view interface_datamart.vw_mpd_sp_ing_delete_log (
    pk,
    mpd_sp_ing_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_ing_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sp_ing_delete_log src;

