-- liquibase formatted sql
-- changeset HALODB:1764329927088 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_dev_distrib_country.sql:null:3453f446669ac889a5df7ed7123fce7b30e6d3f6:create

create or replace force editionable view halodb.vw_mir_dev_distrib_country (
    mir_dev_distrib_country_id,
    mir_device_info_id,
    country_region_type_id,
    country_value,
    last_modified_date
) as
    select
        mir_dev_distrib_country_id,
        mir_device_info_id,
        country_region_type_id,
        country_value,
        last_modified_date
    from
        halodb.mir_dev_distrib_country
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

