-- liquibase formatted sql
-- changeset HALODB:1764329913207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_db_log_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_db_log_2025_11_25.sql:null:b2f2228a30fafa5a8b544a927581dee093d8a1f3:create

create or replace force editionable view halodb.vw_halo_db_log_2025_11_25 (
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
        halo_db_log_tbl_2025_11_25 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

