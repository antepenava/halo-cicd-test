-- liquibase formatted sql
-- changeset HALODB:1764329251087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sae_batch_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sae_batch_last_modified_date.sql:null:e2e413f4a271f1c41c7ea680ac7d7648617b10b4:create

create index halodb.idx_sae_batch_last_modified_date on
    halodb.sae_batch (
        last_modified_date
    );

