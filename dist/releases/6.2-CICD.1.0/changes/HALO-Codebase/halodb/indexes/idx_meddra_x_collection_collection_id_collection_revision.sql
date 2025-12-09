-- liquibase formatted sql
-- changeset HALODB:1764329200981 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_collection_id_collection_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_collection_id_collection_revision.sql:null:07caa8b6b909336e9080212b931b635790311fc1:create

create index halodb.idx_meddra_x_collection_collection_id_collection_revision on
    halodb.meddra_x_collection (
        collection_id,
        collection_revision
    );

