-- liquibase formatted sql
-- changeset HALODB:1764329251282 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sdb_submission_data_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sdb_submission_data_entity_id.sql:null:60adbacc7a0d2e537ccc760fe0c135f053f7def8:create

create index halodb.idx_sdb_submission_data_entity_id on
    halodb.sdb_submission_data (
        entity_id
    );

