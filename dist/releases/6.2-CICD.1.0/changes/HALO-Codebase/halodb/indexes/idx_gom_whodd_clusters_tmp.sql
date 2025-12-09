-- liquibase formatted sql
-- changeset HALODB:1764329149658 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_clusters_tmp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_clusters_tmp.sql:null:9634b3044fc5fb3b11dde907ee940a7ad57bbee4:create

create index halodb.idx_gom_whodd_clusters_tmp on
    halodb.gom_whodd_clusters (
        temporary_ind,
        entity_id
    );

