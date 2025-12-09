-- liquibase formatted sql
-- changeset HALODB:1764329890475 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_data_load_history.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_data_load_history.sql:null:fe7d210ff0c63fd7ba92e8f68e2832744860b448:create

create or replace force editionable view halodb.vw_gom_data_load_history (
    gom_data_load_history_id,
    loadid,
    user_login_id,
    starttime,
    endtime,
    status,
    inserted,
    updated,
    deleted,
    failed,
    template,
    entity_id
) as
    select
        src.gom_data_load_history_id,
        src.loadid,
        src.user_login_id,
        src.starttime,
        src.endtime,
        src.status,
        src.inserted,
        src.updated,
        src.deleted,
        src.failed,
        src.template,
        src.entity_id
    from
        halodb.gom_data_load_history src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

