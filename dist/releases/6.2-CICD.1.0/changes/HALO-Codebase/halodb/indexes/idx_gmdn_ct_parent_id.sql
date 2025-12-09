-- liquibase formatted sql
-- changeset HALODB:1764329105626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_parent_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_parent_id.sql:null:21efaa2d68c7b7f53699103ceec2263d6b8dd7a3:create

create index halodb.idx_gmdn_ct_parent_id on
    halodb.gmdn_ct_hierarchy (
        gmdn_parent_id
    );

