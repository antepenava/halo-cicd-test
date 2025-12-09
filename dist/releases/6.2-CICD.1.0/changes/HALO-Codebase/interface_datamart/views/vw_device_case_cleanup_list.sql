-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954940 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_device_case_cleanup_list.sql:null:3cabf15ccab45c05896b457ca9487dd368263ec1:create

create or replace force editionable view interface_datamart.vw_device_case_cleanup_list (
    master_id,
    version,
    source_rowid
) as
    select
        src.master_id,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_device_case_cleanup_list src;

