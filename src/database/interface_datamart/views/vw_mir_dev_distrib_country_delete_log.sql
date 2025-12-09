create or replace force editionable view interface_datamart.vw_mir_dev_distrib_country_delete_log (
    pk,
    mir_dev_distrib_country_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_distrib_country_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_dev_distrib_country_delete_log src;


-- sqlcl_snapshot {"hash":"08718065a2bd1c2ff285bca5f8ce073da1eebfa7","type":"VIEW","name":"VW_MIR_DEV_DISTRIB_COUNTRY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}