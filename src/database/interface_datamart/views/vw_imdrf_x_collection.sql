create or replace force editionable view interface_datamart.vw_imdrf_x_collection (
    collection_id,
    collection_revision,
    imdrf_l1_code,
    imdrf_l1_name,
    imdrf_l2_code,
    imdrf_l2_name,
    imdrf_l3_code,
    imdrf_l3_name,
    selection_type,
    last_modified_date,
    source_rowid
) as
    select
        src.collection_id,
        src.collection_revision,
        src.imdrf_l1_code,
        src.imdrf_l1_name,
        src.imdrf_l2_code,
        src.imdrf_l2_name,
        src.imdrf_l3_code,
        src.imdrf_l3_name,
        src.selection_type,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_imdrf_x_collection src;


-- sqlcl_snapshot {"hash":"3fa6a891f9264b7d8ab31320920a70c740fd93e2","type":"VIEW","name":"VW_IMDRF_X_COLLECTION","schemaName":"INTERFACE_DATAMART","sxml":""}