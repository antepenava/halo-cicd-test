-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966934 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rmd_x_rmm_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rmd_x_rmm_delete_log.sql:null:f9e9a7d185c4cce83d50ab0db5439b36fcf3f6b7:create

create or replace force editionable view interface_datamart.vw_gom_rmd_x_rmm_delete_log (
    pk,
    gom_rmd_x_rmm_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rmd_x_rmm_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_rmd_x_rmm_delete_log src;

