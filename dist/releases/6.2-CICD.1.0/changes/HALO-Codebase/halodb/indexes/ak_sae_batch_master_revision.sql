-- liquibase formatted sql
-- changeset HALODB:1764329092676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_sae_batch_master_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_sae_batch_master_revision.sql:null:60247c6e483f309de45d82486d85c9b5f2635ae8:create

create unique index halodb.ak_sae_batch_master_revision on
    halodb.sae_batch (
        master_id,
        revision,
        entity_id
    );

