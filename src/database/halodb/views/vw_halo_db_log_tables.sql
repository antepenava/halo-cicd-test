create or replace force editionable view halodb.vw_halo_db_log_tables (
    table_name,
    log_date
) as
    select
        t.object_name,
        replace(
            regexp_substr(t.object_name, '\d\d(\d\d)?\_\d\d\_\d\d'),
            '_',
            '-'
        ) as log_date
    from
        all_objects t
    where
        t.object_name like 'VW_HALO_DB_LOG_%'
        and t.object_name <> 'VW_HALO_DB_LOG_TABLES'
        and t.owner = 'HALODB'
        and t.object_type = 'VIEW'
    order by
        t.object_name desc;


-- sqlcl_snapshot {"hash":"759ad5f9a7c9c74425347c61c69ad7f569f79e8b","type":"VIEW","name":"VW_HALO_DB_LOG_TABLES","schemaName":"HALODB","sxml":""}