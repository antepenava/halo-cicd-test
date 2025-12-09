-- liquibase formatted sql
-- changeset HALODB:1764329886901 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_activity_reg_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_activity_reg_delete_log.sql:null:4e4693553d63dc22489cb257a8e0bfae3b842921:create

create or replace force editionable view halodb.vw_gom_activity_reg_delete_log (
    pk,
    gom_activity_reg_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_activity_reg_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_activity_reg_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

