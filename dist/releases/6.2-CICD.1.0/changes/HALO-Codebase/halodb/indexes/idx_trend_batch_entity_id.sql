-- liquibase formatted sql
-- changeset HALODB:1764329253019 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_trend_batch_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_trend_batch_entity_id.sql:null:04639f174fe9d99590c2cda6dc7d4a8653cd592b:create

create index halodb.idx_trend_batch_entity_id on
    halodb.trend_batch (
        entity_id
    );

