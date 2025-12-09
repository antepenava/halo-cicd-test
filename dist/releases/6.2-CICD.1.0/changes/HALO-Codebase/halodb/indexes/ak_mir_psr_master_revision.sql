-- liquibase formatted sql
-- changeset HALODB:1764329092122 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_psr_master_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_psr_master_revision.sql:null:ca1e923f82a4d19aa0a334099f604bdbf8a440e0:create

create unique index halodb.ak_mir_psr_master_revision on
    halodb.mir_psr (
        master_id,
        revision,
        entity_id
    );

