-- liquibase formatted sql
-- changeset HALODB:1764329911647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_db_log_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_db_log_2025_11_05.sql:null:f455644cc86f1b7261771de46c94af65447cf212:create

create or replace force editionable view halodb.vw_halo_db_log_2025_11_05 (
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
        halo_db_log_tbl_2025_11_05 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

