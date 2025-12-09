-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989317 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_pp_ing_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_pp_ing_delete_log.sql:null:7a8cd6544b9b745d3289c73035817a40c185cc01:create

create or replace force editionable view interface_datamart.vw_mpd_mp_pp_ing_delete_log (
    pk,
    mpd_mp_pp_ing_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_pp_ing_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_pp_ing_delete_log src;

