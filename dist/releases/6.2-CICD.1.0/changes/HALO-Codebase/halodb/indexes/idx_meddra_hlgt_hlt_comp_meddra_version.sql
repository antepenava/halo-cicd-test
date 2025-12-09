-- liquibase formatted sql
-- changeset HALODB:1764329180524 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_meddra_version.sql:null:a5b797243c08f7471aff1a682e76786a3fcb3a75:create

create index halodb.idx_meddra_hlgt_hlt_comp_meddra_version on
    halodb.meddra_hlgt_hlt_comp (
        meddra_version
    );

