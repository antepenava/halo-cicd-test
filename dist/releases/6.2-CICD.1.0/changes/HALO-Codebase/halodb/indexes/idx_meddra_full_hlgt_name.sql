-- liquibase formatted sql
-- changeset HALODB:1764329175586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlgt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlgt_name.sql:null:7c24af8d7a8bf8f2c09158e6d551bdce5ade5ad5:create

create index halodb.idx_meddra_full_hlgt_name on
    halodb.meddra_full (
        hlgt_name
    );

