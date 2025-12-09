-- liquibase formatted sql
-- changeset HALODB:1764329199981 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_synonym_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_synonym_name.sql:null:8d7a1749289e49e7a773a1c668fe81bdd790abb3:create

create index halodb.idx_meddra_synonym_synonym_name on
    halodb.meddra_synonym (
        synonym_name
    );

