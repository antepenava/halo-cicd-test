-- liquibase formatted sql
-- changeset HALODB:1764329936229 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sp_link_mp_pp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sp_link_mp_pp_delete_log.sql:null:a20ef2e6d2a0d6762bb8538a5a455ec2a7bf7c6f:create

create or replace force editionable view halodb.vw_mpd_sp_link_mp_pp_delete_log (
    pk,
    mpd_sp_link_mp_pp_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_link_mp_pp_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_sp_link_mp_pp_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

