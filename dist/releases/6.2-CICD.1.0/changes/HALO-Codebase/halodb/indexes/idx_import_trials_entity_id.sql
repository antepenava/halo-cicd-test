-- liquibase formatted sql
-- changeset HALODB:1764329171214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_import_trials_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_import_trials_entity_id.sql:null:43e26327b64e1a3ef1951a0d2a54d49985191fe0:create

create index halodb.idx_import_trials_entity_id on
    halodb.import_trials (
        entity_id
    );

