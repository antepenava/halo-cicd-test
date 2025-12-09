-- liquibase formatted sql
-- changeset HALODB:1764329177154 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_pt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_pt_name_simplified.sql:null:bca66a395ae2cc9e55c67e39eab597018c9f3ed6:create

create index halodb.idx_meddra_full_pt_name_simplified on
    halodb.meddra_full (
        pt_name_simplified
    );

