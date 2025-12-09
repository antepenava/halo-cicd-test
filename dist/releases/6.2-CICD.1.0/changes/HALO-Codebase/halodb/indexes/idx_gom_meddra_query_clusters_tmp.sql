-- liquibase formatted sql
-- changeset HALODB:1764329133094 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_query_clusters_tmp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_query_clusters_tmp.sql:null:726ddc8ef9497372d88638a695fd4656271bdf2e:create

create index halodb.idx_gom_meddra_query_clusters_tmp on
    halodb.gom_meddra_query_clusters (
        temporary_ind,
        entity_id
    );

