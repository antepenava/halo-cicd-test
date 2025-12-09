-- liquibase formatted sql
-- changeset HALODB:1764329200165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_updated_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_updated_date.sql:null:c5840e26784205feb27a66076b3e9d6ae4104f0c:create

create index halodb.idx_meddra_synonym_updated_date on
    halodb.meddra_synonym (
        updated_date
    );

