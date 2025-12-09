-- liquibase formatted sql
-- changeset HALODB:1764329912525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_db_log_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_db_log_2025_11_16.sql:null:52daf7418961ce554823f8f09bfbaf6a3301c7ef:create

create or replace force editionable view halodb.vw_halo_db_log_2025_11_16 (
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
        halo_db_log_tbl_2025_11_16 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

