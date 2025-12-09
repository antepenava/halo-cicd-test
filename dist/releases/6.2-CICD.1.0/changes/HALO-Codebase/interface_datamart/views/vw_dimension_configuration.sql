-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955019 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_dimension_configuration.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_dimension_configuration.sql:null:493e87100e2f4b8c36b6cd6107c60d4028e1194e:create

create or replace force editionable view interface_datamart.vw_dimension_configuration (
    parameter,
    value,
    source_rowid
) as
    select
        src.parameter,
        src.value,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_configuration src;

