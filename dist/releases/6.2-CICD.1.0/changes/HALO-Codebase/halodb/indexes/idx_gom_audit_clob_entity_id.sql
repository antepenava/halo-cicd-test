-- liquibase formatted sql
-- changeset HALODB:1764329109367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_audit_clob_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_audit_clob_entity_id.sql:null:73de73c5cb16e06f0d181e576a3d0cf87aecedfb:create

create index halodb.idx_gom_audit_clob_entity_id on
    halodb.gom_audit_clob (
        entity_id
    );

