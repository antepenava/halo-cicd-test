-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955579 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gmdn_ct.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gmdn_ct.sql:null:9c0c24dd4557b85392cf9f916e12328a002cf069:create

create or replace force editionable view interface_datamart.vw_gmdn_ct (
    gmdn_ct_id,
    gmdn_ct_code,
    gmdn_ct_name,
    gmdn_ct_definition,
    created_date,
    modified_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.gmdn_ct_id,
        src.gmdn_ct_code,
        src.gmdn_ct_name,
        src.gmdn_ct_definition,
        src.created_date,
        src.modified_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gmdn_ct src;

