-- liquibase formatted sql
-- changeset HALODB:1764329092742 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_trend_master_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_trend_master_revision.sql:null:0e32b4a1a8a163a4b55c8f9fc91e86ae3d86c11d:create

create unique index halodb.ak_trend_master_revision on
    halodb.trend_batch (
        master_id,
        revision,
        entity_id
    );

