-- liquibase formatted sql
-- changeset HALODB:1764329180308 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_hlt_code.sql:null:9f457ffa39f4e0af1f8b4b7fe277acdab6b6b7c7:create

create index halodb.idx_meddra_hlgt_hlt_comp_hlt_code on
    halodb.meddra_hlgt_hlt_comp (
        hlt_code
    );

