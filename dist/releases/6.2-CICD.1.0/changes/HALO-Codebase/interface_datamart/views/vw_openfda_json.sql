-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993244 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_openfda_json.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_openfda_json.sql:null:524b729f7045f6196a9f213341c3118722c1f686:create

create or replace force editionable view interface_datamart.vw_openfda_json (
    id,
    fetched_at,
    result,
    source_rowid
) as
    select
        src.id,
        src.fetched_at,
        src.result,
        src.rowid as source_rowid
    from
        halodb.vw_openfda_json src;

