create or replace force editionable view interface_datamart.vw_gom_dev_distrib_country (
    gom_dev_distrib_country_id,
    gom_e2br3_g_k_device_id,
    country_region_type_id,
    country_value,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_dev_distrib_country_id,
        src.gom_e2br3_g_k_device_id,
        src.country_region_type_id,
        src.country_value,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_dev_distrib_country src;


-- sqlcl_snapshot {"hash":"eec770545dcfb063d21b9afaf67f49a4fcef8625","type":"VIEW","name":"VW_GOM_DEV_DISTRIB_COUNTRY","schemaName":"INTERFACE_DATAMART","sxml":""}