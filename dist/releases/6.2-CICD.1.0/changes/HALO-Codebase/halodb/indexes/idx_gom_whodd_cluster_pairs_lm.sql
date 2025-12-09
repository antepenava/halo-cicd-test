-- liquibase formatted sql
-- changeset HALODB:1764329149283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_pairs_lm.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_pairs_lm.sql:null:2e1a2b3f5a609c25ddffedea94165fc924f0f6d8:create

create index halodb.idx_gom_whodd_cluster_pairs_lm on
    halodb.gom_whodd_cluster_pairs (
        linked_master_id,
        linked_revision,
        entity_id
    );

