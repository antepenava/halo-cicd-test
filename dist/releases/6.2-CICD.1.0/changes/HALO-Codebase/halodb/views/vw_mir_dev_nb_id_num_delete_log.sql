-- liquibase formatted sql
-- changeset HALODB:1764329927461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_dev_nb_id_num_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_dev_nb_id_num_delete_log.sql:null:a66e9a252023bda790f0b31ad279dc73a686cd95:create

create or replace force editionable view halodb.vw_mir_dev_nb_id_num_delete_log (
    pk,
    mir_dev_nb_id_num_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_nb_id_num_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_dev_nb_id_num_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

