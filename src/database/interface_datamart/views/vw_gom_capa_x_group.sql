create or replace force editionable view interface_datamart.vw_gom_capa_x_group (
    gom_capa_x_group_id,
    cxg_capaid,
    cxg_groupid,
    capa_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.cxg_id as gom_capa_x_group_id,
        src.cxg_capaid,
        src.cxg_groupid,
        src.capa_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_capa_x_group src;


-- sqlcl_snapshot {"hash":"d1640c107aad84a95884013de7d8b9e4f2cc15b1","type":"VIEW","name":"VW_GOM_CAPA_X_GROUP","schemaName":"INTERFACE_DATAMART","sxml":""}