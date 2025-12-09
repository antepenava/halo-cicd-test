-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968645 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_therapy.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_therapy.sql:null:48e5102d592aa9e75899189efb0c8adb90ef25cd:create

create or replace force editionable view interface_datamart.vw_gom_therapy (
    gom_therapy_id,
    master_id,
    revision,
    compound_code,
    therapy_type,
    therapy_name,
    generic_name,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as gom_therapy_id,
        src.master_id,
        src.revision,
        src.compound_code,
        src.therapy_type,
        src.therapy_name,
        src.generic_name,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_therapy src;

