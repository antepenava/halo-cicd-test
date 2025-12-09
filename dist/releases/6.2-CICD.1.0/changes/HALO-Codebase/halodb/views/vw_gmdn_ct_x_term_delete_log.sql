-- liquibase formatted sql
-- changeset HALODB:1764329886201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_ct_x_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_ct_x_term_delete_log.sql:null:daa4d344e3cfd07f0a43fe14991dd7c3e70d727b:create

create or replace force editionable view halodb.vw_gmdn_ct_x_term_delete_log (
    pk,
    gmdn_ct_x_term_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_x_term_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gmdn_ct_x_term_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

