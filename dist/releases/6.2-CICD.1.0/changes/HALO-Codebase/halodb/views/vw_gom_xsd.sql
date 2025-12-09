-- liquibase formatted sql
-- changeset HALODB:1764329910847 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_xsd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_xsd.sql:null:447635fa1a02b3af975ae4d036edd40208985871:create

create or replace force editionable view halodb.vw_gom_xsd (
    gom_xsd_id,
    schema_name,
    xsd_xml,
    xsd_clob,
    entity_id
) as
    select
        src.gom_xsd_id,
        src.schema_name,
        src.xsd_xml,
        src.xsd_clob,
        src.entity_id
    from
        halodb.gom_xsd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

