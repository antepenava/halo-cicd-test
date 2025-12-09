-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984082 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_device_info_distrib.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_device_info_distrib.sql:null:42f92aad9d2097aa3b6ffd05c33d4b3af141358d:create

create or replace force editionable view interface_datamart.vw_mir_device_info_distrib (
    mir_device_info_distrib_id,
    mir_device_info_id,
    distrib_outside_eu,
    distrib_all_countries_flag,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_device_info_distrib_id,
        src.mir_device_info_id,
        src.distrib_outside_eu,
        src.distrib_all_countries_flag,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_device_info_distrib src;

