create or replace force editionable view interface_datamart.vw_gom_dev_distrib_country_delete_log (
    pk,
    gom_dev_distrib_country_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_distrib_country_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_dev_distrib_country_delete_log src;


-- sqlcl_snapshot {"hash":"1247328851d56c5a1b868d537cff6d03ecb0f0ec","type":"VIEW","name":"VW_GOM_DEV_DISTRIB_COUNTRY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}