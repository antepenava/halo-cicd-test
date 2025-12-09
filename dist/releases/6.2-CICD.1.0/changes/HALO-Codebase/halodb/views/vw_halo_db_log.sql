-- liquibase formatted sql
-- changeset HALODB:1764329911063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_db_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_db_log.sql:null:8667af36f1eb3feaab6f0c87908cf805e3b3c554:create

create or replace force editionable view halodb.vw_halo_db_log (
    pk,
    log_timestamp,
    module_name,
    user_name,
    package_name,
    procedure_name,
    log_level,
    log_text,
    session_id
) as
    select
        src.pk,
        src.log_timestamp,
        src.module_name,
        src.user_name,
        src.package_name,
        src.procedure_name,
        src.log_level,
        src.log_text,
        src.session_id
    from
        halodb.halo_db_log_syn src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

