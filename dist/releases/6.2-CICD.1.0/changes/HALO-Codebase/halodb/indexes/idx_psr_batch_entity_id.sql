-- liquibase formatted sql
-- changeset HALODB:1764329250052 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_batch_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_batch_entity_id.sql:null:dcca7cb4c5c4968505e546f69a22e6a4e54e3c24:create

create index halodb.idx_psr_batch_entity_id on
    halodb.psr_batch (
        entity_id
    );

