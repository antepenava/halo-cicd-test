-- liquibase formatted sql
-- changeset HALODB:1764329132523 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_cluster_members_term_collection.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_cluster_members_term_collection.sql:null:c36dadb43bef21f6f11912425563fc620cf27a49:create

create unique index halodb.idx_gom_meddra_cluster_members_term_collection on
    halodb.gom_meddra_cluster_members (
        entity_id,
        gom_meddra_cluster_id,
        term_collection_id,
        term_collection_revision
    );

