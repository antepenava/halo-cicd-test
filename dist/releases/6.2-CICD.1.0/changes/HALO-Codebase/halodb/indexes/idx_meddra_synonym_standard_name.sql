-- liquibase formatted sql
-- changeset HALODB:1764329199863 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_standard_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_standard_name.sql:null:8eb37625e245aed66d67155f61fd0d35a2de74cc:create

create index halodb.idx_meddra_synonym_standard_name on
    halodb.meddra_synonym (
        standard_name
    );

