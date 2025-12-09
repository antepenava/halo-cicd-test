-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955226 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_dimension_refresh.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_dimension_refresh.sql:null:eab95f6e4c5064bcf5440e561de0d09f391ec2aa:create

create or replace force editionable view interface_datamart.vw_dimension_refresh (
    master_id,
    revision,
    master_coreprocess,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.master_coreprocess,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_refresh src;

