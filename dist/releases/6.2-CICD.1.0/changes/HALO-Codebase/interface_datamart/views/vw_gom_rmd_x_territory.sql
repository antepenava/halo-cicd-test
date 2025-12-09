-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966987 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rmd_x_territory.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rmd_x_territory.sql:null:3e27bb6cfe3c5caaadbf948525043189dc87d6be:create

create or replace force editionable view interface_datamart.vw_gom_rmd_x_territory (
    gom_rmd_x_territory_id,
    rxt_rmdid,
    rxt_territoryid,
    rmd_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.rxt_id as gom_rmd_x_territory_id,
        src.rxt_rmdid,
        src.rxt_territoryid,
        src.rmd_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_rmd_x_territory src;

