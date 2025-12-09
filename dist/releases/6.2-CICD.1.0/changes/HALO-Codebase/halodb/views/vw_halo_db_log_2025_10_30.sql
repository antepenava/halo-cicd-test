-- liquibase formatted sql
-- changeset HALODB:1764329911205 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_db_log_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_db_log_2025_10_30.sql:null:68acadd42a14e6055907125795bfeffba19a2222:create

create or replace force editionable view halodb.vw_halo_db_log_2025_10_30 (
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
        halo_db_log_tbl_2025_10_30 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

