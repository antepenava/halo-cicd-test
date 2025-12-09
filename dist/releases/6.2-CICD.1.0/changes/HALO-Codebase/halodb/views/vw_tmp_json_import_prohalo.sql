-- liquibase formatted sql
-- changeset HALODB:1764329941865 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_tmp_json_import_prohalo.sql
-- sqlcl_snapshot src/database/halodb/views/vw_tmp_json_import_prohalo.sql:null:fd269ea76255980983210e3491cdb0150bf483ff:create

create or replace force editionable view halodb.vw_tmp_json_import_prohalo (
    date_start,
    json_data
) as
    select
        date_start,
        json_data
    from
        halodb.tmp_json_import_prohalo
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

