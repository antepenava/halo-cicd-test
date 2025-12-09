-- liquibase formatted sql
-- changeset HALODB:1764329676908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\halo_audit_rev_only.sql
-- sqlcl_snapshot src/database/halodb/tables/halo_audit_rev_only.sql:null:b5d6365bf654477160ec4e7617e1dc50dacb86a0:create

create global temporary table halodb.halo_audit_rev_only (
    master_id number,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
) on commit delete rows
    parallel;

alter table halodb.halo_audit_rev_only
    add constraint halo_audit_rev_only_master_id_nn check ( master_id is not null ) enable;

