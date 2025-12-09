-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329967042 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rmd_x_territory_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rmd_x_territory_delete_log.sql:null:b3bf3a3660a618c4b40ada298e08d940558fb19a:create

create or replace force editionable view interface_datamart.vw_gom_rmd_x_territory_delete_log (
    pk,
    gom_rmd_x_territory_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rmd_x_territory_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_rmd_x_territory_delete_log src;

