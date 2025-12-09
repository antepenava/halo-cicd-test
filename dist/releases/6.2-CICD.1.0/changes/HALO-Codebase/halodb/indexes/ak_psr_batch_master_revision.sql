-- liquibase formatted sql
-- changeset HALODB:1764329092617 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_psr_batch_master_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_psr_batch_master_revision.sql:null:1f35d278de3656f537a328598d643c1d107ceb4d:create

create unique index halodb.ak_psr_batch_master_revision on
    halodb.psr_batch (
        master_id,
        revision,
        entity_id
    );

