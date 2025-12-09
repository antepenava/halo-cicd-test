-- liquibase formatted sql
-- changeset HALODB:1764329132461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_cluster_members_cluster_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_cluster_members_cluster_id.sql:null:67379854722fddd99dfeec5499e0d04661c15f67:create

create index halodb.idx_gom_meddra_cluster_members_cluster_id on
    halodb.gom_meddra_cluster_members (
        gom_meddra_cluster_id
    );

