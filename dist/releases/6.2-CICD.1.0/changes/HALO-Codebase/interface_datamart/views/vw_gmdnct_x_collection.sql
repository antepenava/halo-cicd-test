-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956243 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gmdnct_x_collection.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gmdnct_x_collection.sql:null:d6ad6eb6e8faa5213ac1f1cd186f9c67a94213b6:create

create or replace force editionable view interface_datamart.vw_gmdnct_x_collection (
    collection_id,
    collection_revision,
    gmdn_ct_code,
    last_modified_date,
    source_rowid
) as
    select
        src.collection_id,
        src.collection_revision,
        src.gmdn_ct_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gmdnct_x_collection src;

