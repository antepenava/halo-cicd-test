-- liquibase formatted sql
-- changeset HALODB:1764329896070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_e_x_references_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_e_x_references_delete_log.sql:null:7072646f5ce37942d13f1aecb9f38947d3210cb1:create

create or replace force editionable view halodb.vw_gom_e2br3_e_x_references_delete_log (
    pk,
    gom_e2br3_e_x_references_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_e_x_references_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_e_x_references_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

