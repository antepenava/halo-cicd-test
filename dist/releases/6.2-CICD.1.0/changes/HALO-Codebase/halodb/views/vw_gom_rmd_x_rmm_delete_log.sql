-- liquibase formatted sql
-- changeset HALODB:1764329906083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_rmd_x_rmm_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_rmd_x_rmm_delete_log.sql:null:d941a12da488c68d784e321627113bf9e9ae4c55:create

create or replace force editionable view halodb.vw_gom_rmd_x_rmm_delete_log (
    pk,
    gom_rmd_x_rmm_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rmd_x_rmm_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_rmd_x_rmm_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

