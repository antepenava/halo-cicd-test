-- liquibase formatted sql
-- changeset HALODB:1764329196437 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_language_code.sql:null:e088a6e7721fbcf328de9495d8415ae8b261d161:create

create index halodb.idx_meddra_smq_list_language_code on
    halodb.meddra_smq_list (
        language_code
    );

