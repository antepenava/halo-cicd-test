-- liquibase formatted sql
-- changeset HALODB:1764329902082 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_meddra_dict_xml_full.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_meddra_dict_xml_full.sql:null:c93975cf8e5054784f16991c387a53c6d574b669:create

create or replace force editionable view halodb.vw_gom_meddra_dict_xml_full (
    gom_meddra_dict_xml_full_id,
    data,
    version,
    language,
    data_raw,
    data_long,
    last_modified_date,
    entity_id
) as
    select
        src.gom_meddra_dict_xml_full_id,
        src.data,
        src.version,
        src.language,
        src.data_raw,
        src.data_long,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_meddra_dict_xml_full src
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

