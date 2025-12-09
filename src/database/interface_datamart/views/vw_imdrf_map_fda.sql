create or replace force editionable view interface_datamart.vw_imdrf_map_fda (
    created_date,
    fda_code,
    imdrf_code,
    modified_date,
    ncit_code,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.created_date,
        src.fda_code,
        src.imdrf_code,
        src.modified_date,
        src.ncit_code,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_imdrf_map_fda src;


-- sqlcl_snapshot {"hash":"72d8466471fe164e639443c6f9c6df1e8f13460d","type":"VIEW","name":"VW_IMDRF_MAP_FDA","schemaName":"INTERFACE_DATAMART","sxml":""}