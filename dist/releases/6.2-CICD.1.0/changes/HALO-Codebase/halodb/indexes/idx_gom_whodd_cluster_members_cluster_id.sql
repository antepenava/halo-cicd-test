-- liquibase formatted sql
-- changeset HALODB:1764329149147 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_members_cluster_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_members_cluster_id.sql:null:8cf8af51eb4e4e081c65317d04e994a40d4418ce:create

create index halodb.idx_gom_whodd_cluster_members_cluster_id on
    halodb.gom_whodd_cluster_members (
        gom_whodd_cluster_id
    );

