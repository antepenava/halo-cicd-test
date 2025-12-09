-- liquibase formatted sql
-- changeset HALODB:1764329196495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_language_code_u.sql:null:607d35bd6e1f12c2bd53ba673b528edab16c13e9:create

create index halodb.idx_meddra_smq_list_language_code_u on
    halodb.meddra_smq_list ( upper(language_code) );

