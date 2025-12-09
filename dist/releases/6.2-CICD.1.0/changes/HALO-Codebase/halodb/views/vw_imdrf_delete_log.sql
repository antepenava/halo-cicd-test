-- liquibase formatted sql
-- changeset HALODB:1764329916254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_imdrf_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_imdrf_delete_log.sql:null:dfd938ed233608b717b118f0ab5cdf1652705102:create

create or replace force editionable view halodb.vw_imdrf_delete_log (
    pk,
    imdrf_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.imdrf_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.imdrf_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

