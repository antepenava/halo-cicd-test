-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983240 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_dev_distrib_country.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_dev_distrib_country.sql:null:d79eb738554a071cc5f279696ce330a7006f132e:create

create or replace force editionable view interface_datamart.vw_mir_dev_distrib_country (
    mir_dev_distrib_country_id,
    mir_device_info_id,
    country_region_type_id,
    country_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_dev_distrib_country_id,
        src.mir_device_info_id,
        src.country_region_type_id,
        src.country_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_dev_distrib_country src;

