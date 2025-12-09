-- liquibase formatted sql
-- changeset HALODB:1764329911489 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_db_log_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_db_log_2025_11_03.sql:null:dd69ade442f3ebec2d6c7325472db8c3d4604913:create

create or replace force editionable view halodb.vw_halo_db_log_2025_11_03 (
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
        halo_db_log_tbl_2025_11_03 src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

