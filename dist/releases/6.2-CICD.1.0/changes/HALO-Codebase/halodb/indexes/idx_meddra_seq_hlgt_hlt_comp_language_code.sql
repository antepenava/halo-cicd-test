-- liquibase formatted sql
-- changeset HALODB:1764329187581 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_language_code.sql:null:c804fae8c87f9f8c0fe4996ca266eba7e1cf98c7:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_language_code on
    halodb.meddra_seq_hlgt_hlt_comp (
        language_code
    );

