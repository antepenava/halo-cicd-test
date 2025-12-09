-- liquibase formatted sql
-- changeset HALODB:1764329928362 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_device_info_distrib.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_device_info_distrib.sql:null:f650295d7f699e8cd54051eb693cad1c06e76164:create

create or replace force editionable view halodb.vw_mir_device_info_distrib (
    mir_device_info_distrib_id,
    mir_device_info_id,
    distrib_outside_eu,
    distrib_all_countries_flag,
    last_modified_date
) as
    select
        src.mir_device_info_distrib_id,
        src.mir_device_info_id,
        src.distrib_outside_eu,
        src.distrib_all_countries_flag,
        src.last_modified_date
    from
        halodb.mir_device_info_distrib src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

