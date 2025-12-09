-- liquibase formatted sql
-- changeset HALODB:1764329936834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_st_mfl_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_st_mfl_delete_log.sql:null:d8c3f08db49ad953557c1073d44c833fdbd4eb2c:create

create or replace force editionable view halodb.vw_mpd_st_mfl_delete_log (
    pk,
    mpd_st_mfl_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_st_mfl_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_st_mfl_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

