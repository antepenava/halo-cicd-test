-- liquibase formatted sql
-- changeset HALODB:1764329908575 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_usergroups_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_usergroups_delete_log.sql:null:bba9148b88c5715380b5aa17fd967b630ae7010d:create

create or replace force editionable view halodb.vw_gom_usergroups_delete_log (
    pk,
    gom_usergroups_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_usergroups_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_usergroups_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

