-- liquibase formatted sql
-- changeset HALODB:1764329891524 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_si_period_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_si_period_delete_log.sql:null:06d33b4b4c888f79149c4e3619d734622cd237b3:create

create or replace force editionable view halodb.vw_gom_dev_si_period_delete_log (
    pk,
    gom_dev_si_period_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_si_period_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_dev_si_period_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

