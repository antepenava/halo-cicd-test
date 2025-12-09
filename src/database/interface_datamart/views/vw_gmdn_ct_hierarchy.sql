create or replace force editionable view interface_datamart.vw_gmdn_ct_hierarchy (
    gmdn_ct_hierarchy_id,
    gmdn_id,
    gmdn_ct_code,
    gmdn_parent_id,
    gmdn_level,
    gmdn_name,
    gmdn_definition,
    created_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.gmdn_ct_hierarchy_id,
        src.gmdn_id,
        src.gmdn_ct_code,
        src.gmdn_parent_id,
        src.gmdn_level,
        src.gmdn_name,
        src.gmdn_definition,
        src.created_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gmdn_ct_hierarchy src;


-- sqlcl_snapshot {"hash":"a9a35c5dc4a98e9325abaa4d6d50fdd28981541a","type":"VIEW","name":"VW_GMDN_CT_HIERARCHY","schemaName":"INTERFACE_DATAMART","sxml":""}