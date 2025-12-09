-- liquibase formatted sql
-- changeset HALODB:1764329180353 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_language_code.sql:null:0b7b69d6c9528002b5439fae1f6688a6c6e86780:create

create index halodb.idx_meddra_hlgt_hlt_comp_language_code on
    halodb.meddra_hlgt_hlt_comp (
        language_code
    );

