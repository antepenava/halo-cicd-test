-- liquibase formatted sql
-- changeset HALODB:1764329149380 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_pairs_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_pairs_mr.sql:null:762e7680efbc1f139bbebe5ae4cbd48fcbf56333:create

create index halodb.idx_gom_whodd_cluster_pairs_mr on
    halodb.gom_whodd_cluster_pairs (
        master_id,
        revision,
        entity_id
    );

