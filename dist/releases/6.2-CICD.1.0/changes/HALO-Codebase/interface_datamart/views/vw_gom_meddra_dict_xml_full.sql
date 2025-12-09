-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329963786 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_meddra_dict_xml_full.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_meddra_dict_xml_full.sql:null:3fa4d52c5c301f7a57877cb529afe155ec4f24ac:create

create or replace force editionable view interface_datamart.vw_gom_meddra_dict_xml_full (
    data,
    data_long,
    data_raw,
    language,
    version,
    source_rowid
) as
    select
        src.data,
        src.data_long,
        src.data_raw,
        src.language,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_gom_meddra_dict_xml_full src;

