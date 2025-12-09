-- liquibase formatted sql
-- changeset HALODB:1764329936384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sp_link_pi_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sp_link_pi_delete_log.sql:null:83d7acca611fae0cacd740b0541811cc81b1c240:create

create or replace force editionable view halodb.vw_mpd_sp_link_pi_delete_log (
    pk,
    mpd_sp_link_pi_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_link_pi_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_sp_link_pi_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

