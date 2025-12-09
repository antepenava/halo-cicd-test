-- liquibase formatted sql
-- changeset HALODB:1764329910917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_audit_rev_only.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_audit_rev_only.sql:null:620123d1b70dc102ed2702595860720c7b76266e:create

create or replace force editionable view halodb.vw_halo_audit_rev_only (
    master_id
) as
    select
        master_id
    from
        halodb.halo_audit_rev_only src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

