-- liquibase formatted sql
-- changeset HALODB:1764329149446 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_pairs_sim.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_pairs_sim.sql:null:a370aeaa0a6e9860e6d603101cd9ead1d269d265:create

create index halodb.idx_gom_whodd_cluster_pairs_sim on
    halodb.gom_whodd_cluster_pairs (
        similarity,
        entity_id
    );

