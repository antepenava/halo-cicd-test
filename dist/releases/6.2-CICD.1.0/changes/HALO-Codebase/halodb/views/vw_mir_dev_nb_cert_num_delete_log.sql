-- liquibase formatted sql
-- changeset HALODB:1764329927306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_dev_nb_cert_num_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_dev_nb_cert_num_delete_log.sql:null:abe94a7b8c503c1b0e995114a96881503a2d30c3:create

create or replace force editionable view halodb.vw_mir_dev_nb_cert_num_delete_log (
    pk,
    mir_dev_nb_cert_num_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_nb_cert_num_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_dev_nb_cert_num_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

