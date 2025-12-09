-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957404 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_burn_links.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_burn_links.sql:null:3adc6416e917426d4313ec78b9d59d9a16ae3129:create

create or replace force editionable view interface_datamart.vw_gom_burn_links (
    id,
    user_login_id,
    created,
    used,
    hash,
    source_rowid
) as
    select
        src.id,
        src.user_login_id,
        src.created,
        src.used,
        src.hash,
        src.rowid as source_rowid
    from
        halodb.vw_gom_burn_links src;

