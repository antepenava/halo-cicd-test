-- liquibase formatted sql
-- changeset HALODB:1764329149238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_cluster_members_tmp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_cluster_members_tmp.sql:null:c381738db47f8561c55b1c27dd26a8f42d80aeee:create

create index halodb.idx_gom_whodd_cluster_members_tmp on
    halodb.gom_whodd_cluster_members (
        temporary_ind,
        entity_id
    );

