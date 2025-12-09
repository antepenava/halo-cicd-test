-- liquibase formatted sql
-- changeset HALODB:1764329092180 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_sae_master_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_sae_master_revision.sql:null:0772d0de8550b8a986e087c7a87f4e11648a0f74:create

create unique index halodb.ak_mir_sae_master_revision on
    halodb.mir_sae (
        master_id,
        revision,
        entity_id
    );

