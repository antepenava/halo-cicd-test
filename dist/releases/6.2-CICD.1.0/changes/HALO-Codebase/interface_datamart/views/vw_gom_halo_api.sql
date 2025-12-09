-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961810 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_halo_api.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_halo_api.sql:null:96d732b757866bd4a865ed0cd948bd412b603b63:create

create or replace force editionable view interface_datamart.vw_gom_halo_api (
    api_endpoint,
    api_group,
    api_method,
    api_module,
    enabled,
    mastered,
    source_code,
    last_modified_date,
    source_rowid
) as
    select
        src.api_endpoint,
        src.api_group,
        src.api_method,
        src.api_module,
        src.enabled,
        src.mastered,
        src.source_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_halo_api src;

