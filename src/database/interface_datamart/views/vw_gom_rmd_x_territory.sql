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


-- sqlcl_snapshot {"hash":"3e27bb6cfe3c5caaadbf948525043189dc87d6be","type":"VIEW","name":"VW_GOM_RMD_X_TERRITORY","schemaName":"INTERFACE_DATAMART","sxml":""}