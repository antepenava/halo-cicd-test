-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961889 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_halo_entities.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_halo_entities.sql:null:29e2e10b88de2f494008cd1fa618230fd07b917c:create

create or replace force editionable view interface_datamart.vw_gom_halo_entities (
    root_orgentity_id,
    created_date,
    entity_name,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.root_orgentity_id,
        src.created_date,
        src.entity_name,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_halo_entities src;

