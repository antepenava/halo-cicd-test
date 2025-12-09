-- liquibase formatted sql
-- changeset HALODB:1764329890944 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_distrib_country.sql:null:ad02747c1be15f8b83db5e225e41ddb106789cdc:create

create or replace force editionable view halodb.vw_gom_dev_distrib_country (
    gom_dev_distrib_country_id,
    gom_e2br3_g_k_device_id,
    country_region_type_id,
    country_value,
    last_modified_date,
    created_date,
    entity_id
) as
    select
        src.gom_dev_distrib_country_id,
        src.gom_e2br3_g_k_device_id,
        src.country_region_type_id,
        src.country_value,
        src.last_modified_date,
        src.created_date,
        src.entity_id
    from
        halodb.gom_dev_distrib_country src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

