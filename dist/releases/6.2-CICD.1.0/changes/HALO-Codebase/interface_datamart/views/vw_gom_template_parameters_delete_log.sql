-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968298 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_template_parameters_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_template_parameters_delete_log.sql:null:6e7e0f76c5dfc6b1587b5cf652be8aac5926a50f:create

create or replace force editionable view interface_datamart.vw_gom_template_parameters_delete_log (
    pk,
    gom_template_parameters_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_template_parameters_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_template_parameters_delete_log src;

