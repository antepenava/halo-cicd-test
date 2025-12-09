create or replace force editionable view halodb.vw_halo_db_log_2025_11_19 (
    pk,
    log_timestamp,
    module_name,
    user_name,
    package_name,
    procedure_name,
    log_level,
    log_text,
    duration,
    session_id,
    entity_id
) as
    select
        pk,
        log_timestamp,
        module_name,
        user_name,
        package_name,
        procedure_name,
        log_level,
        log_text,
        log_timestamp - lag(log_timestamp, 1, null)
                        over(partition by entity_id, session_id, user_name
                             order by
                                 pk
        ) as duration,
        session_id,
        entity_id
    from
        halo_db_log_tbl_2025_11_19 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"927af23f718dc9b9c159835ae8e979c891d6083c","type":"VIEW","name":"VW_HALO_DB_LOG_2025_11_19","schemaName":"HALODB","sxml":""}