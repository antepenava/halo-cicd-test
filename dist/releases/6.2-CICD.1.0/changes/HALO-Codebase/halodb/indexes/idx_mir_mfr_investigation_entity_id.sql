-- liquibase formatted sql
-- changeset HALODB:1764329211635 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_investigation_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_investigation_entity_id.sql:null:cb17968bce29d69d18c196c32c0f53e8715b946a:create

create index halodb.idx_mir_mfr_investigation_entity_id on
    halodb.mir_mfr_investigation (
        entity_id
    );

