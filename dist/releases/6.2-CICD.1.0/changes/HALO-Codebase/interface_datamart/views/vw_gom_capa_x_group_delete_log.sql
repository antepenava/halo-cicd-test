-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957533 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_capa_x_group_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_capa_x_group_delete_log.sql:null:4eb2bfe9d3c81e9c77b5cc8e946fc8d1bfb31acc:create

create or replace force editionable view interface_datamart.vw_gom_capa_x_group_delete_log (
    pk,
    gom_capa_x_group_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_capa_x_group_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_capa_x_group_delete_log src;

