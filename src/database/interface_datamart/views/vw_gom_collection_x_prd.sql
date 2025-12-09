create or replace force editionable view interface_datamart.vw_gom_collection_x_prd (
    gom_collection_x_prd_id,
    member_collection_master_id,
    master_id,
    revision,
    atc_code,
    category,
    path,
    scope,
    selection_type,
    weight,
    who_drug_code,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_collection_x_prd_id,
        src.member_collection_master_id,
        src.master_id,
        src.revision,
        src.atc_code,
        src.category,
        src.path,
        src.scope,
        src.selection_type,
        src.weight,
        src.who_drug_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_collection_x_prd src;


-- sqlcl_snapshot {"hash":"d06a5aa4427877ae6248bd9148e770d641879350","type":"VIEW","name":"VW_GOM_COLLECTION_X_PRD","schemaName":"INTERFACE_DATAMART","sxml":""}