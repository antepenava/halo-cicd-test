-- liquibase formatted sql
-- changeset HALODB:1764329917020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_import_qmsdocs_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/views/vw_import_qmsdocs_temp_audit.sql:null:1474234e46e211e0d7e3e3386f89a95eede3007d:create

create or replace force editionable view halodb.vw_import_qmsdocs_temp_audit (
    audit_seq,
    old_new,
    audit_user,
    audit_timestamp,
    training_id,
    name,
    version,
    process,
    valid_from,
    owner
) as
    select
        audit_seq,
        old_new,
        audit_user,
        audit_timestamp,
        training_id,
        name,
        version,
        process,
        valid_from,
        owner
    from
        halodb.import_qmsdocs_temp_audit src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

