-- liquibase formatted sql
-- changeset HALODB:1764329180407 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_language_code_u.sql:null:bea5a1c19fe2d5ea6e7d6e92802e189696766179:create

create index halodb.idx_meddra_hlgt_hlt_comp_language_code_u on
    halodb.meddra_hlgt_hlt_comp ( upper(language_code) );

