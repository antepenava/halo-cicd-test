-- liquibase formatted sql
-- changeset HALODB:1764329109495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_blobs_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_blobs_entity_id.sql:null:0a4350a2855e6e7134485193801ac674f7d927a9:create

create index halodb.idx_gom_blobs_entity_id on
    halodb.gom_blobs (
        entity_id
    );

