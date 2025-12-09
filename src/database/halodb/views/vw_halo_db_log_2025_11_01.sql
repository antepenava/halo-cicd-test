create or replace force editionable view halodb.vw_halo_db_log_2025_11_01 (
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
        halo_db_log_tbl_2025_11_01 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"f20ea0fc559ca97a86bf592790f799ebff399807","type":"VIEW","name":"VW_HALO_DB_LOG_2025_11_01","schemaName":"HALODB","sxml":""}