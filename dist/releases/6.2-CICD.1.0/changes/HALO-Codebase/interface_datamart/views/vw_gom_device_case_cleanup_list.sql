-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329960130 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_device_case_cleanup_list.sql:null:faf6d30afeb80a2b9c6bb010169bc3227a2eec70:create

create or replace force editionable view interface_datamart.vw_gom_device_case_cleanup_list (
    master_id,
    revision,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.rowid as source_rowid
    from
        halodb.vw_gom_device_case_cleanup_list src;

