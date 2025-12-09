-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994617 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_sg.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_sg.sql:null:aabc73938efd7d18b71bc6a4a33387fad9142621:create

create or replace force editionable view interface_datamart.vw_sg (
    id,
    status,
    source_rowid
) as
    select
        src.id,
        src.status,
        src.rowid as source_rowid
    from
        halodb.vw_sg src;

