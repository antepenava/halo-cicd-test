-- liquibase formatted sql
-- changeset HALODB:1764329149505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_pairs_tmp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_pairs_tmp.sql:null:f28de64d14d5fa83e6440a002e5adfe59a83c2e1:create

create index halodb.idx_gom_whodd_cluster_pairs_tmp on
    halodb.gom_whodd_cluster_pairs (
        temporary_ind,
        entity_id
    );

