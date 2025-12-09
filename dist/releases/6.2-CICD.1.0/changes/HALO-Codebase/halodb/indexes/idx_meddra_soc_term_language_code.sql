-- liquibase formatted sql
-- changeset HALODB:1764329198547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_language_code.sql:null:bac53b6f7ee1cd79d834cf2977bec438d2832612:create

create index halodb.idx_meddra_soc_term_language_code on
    halodb.meddra_soc_term (
        language_code
    );

