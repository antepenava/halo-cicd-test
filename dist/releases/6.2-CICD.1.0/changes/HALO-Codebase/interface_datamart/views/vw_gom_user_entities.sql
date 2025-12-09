-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968705 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_user_entities.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_user_entities.sql:null:8a73cc8e5e248d911b9c14fedc20d123f0eb4d97:create

create or replace force editionable view interface_datamart.vw_gom_user_entities (
    user_id,
    user_orgentity_id,
    created_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.user_id,
        src.user_orgentity_id,
        src.created_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_user_entities src;

