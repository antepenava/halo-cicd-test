-- liquibase formatted sql
-- changeset HALODB:1764329149330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_pairs_lmd.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_pairs_lmd.sql:null:0f18989a25597fb61012d05cee0d1f637220bce3:create

create index halodb.idx_gom_whodd_cluster_pairs_lmd on
    halodb.gom_whodd_cluster_pairs (
        last_modified_date,
        entity_id
    );

