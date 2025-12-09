-- liquibase formatted sql
-- changeset HALODB:1764329149190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_members_term_collection.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_members_term_collection.sql:null:e79f379fd6e31d8e48dd3e7397eddcb486b162b3:create

create index halodb.idx_gom_whodd_cluster_members_term_collection on
    halodb.gom_whodd_cluster_members (
        gom_whodd_cluster_id,
        term_collection_id,
        term_collection_revision
    );

