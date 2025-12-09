-- liquibase formatted sql
-- changeset HALODB:1764329941614 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_term_level_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_term_level_x_collection_delete_log.sql:null:28f0d929316a830f112e0c2cca9ed41d596a551e:create

create or replace force editionable view halodb.vw_term_level_x_collection_delete_log (
    pk,
    term_level_x_collection_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.term_level_x_collection_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.term_level_x_collection_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

