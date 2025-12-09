-- liquibase formatted sql
-- changeset HALODB:1764329913368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_db_log_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_db_log_2025_11_27.sql:null:ea8d43c156ed9c0bf93f112c7bdb8a7e85f7a5d8:create

create or replace force editionable view halodb.vw_halo_db_log_2025_11_27 (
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
        halo_db_log_tbl_2025_11_27 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

