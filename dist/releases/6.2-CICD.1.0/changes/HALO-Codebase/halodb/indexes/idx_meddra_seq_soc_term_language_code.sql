-- liquibase formatted sql
-- changeset HALODB:1764329194273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_language_code.sql:null:83ca4054c49c0f80da87c53df76e94583a4391fa:create

create index halodb.idx_meddra_seq_soc_term_language_code on
    halodb.meddra_seq_soc_term (
        language_code
    );

