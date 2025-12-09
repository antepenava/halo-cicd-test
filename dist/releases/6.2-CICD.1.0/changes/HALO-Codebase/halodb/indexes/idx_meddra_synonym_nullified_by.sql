-- liquibase formatted sql
-- changeset HALODB:1764329199619 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_nullified_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_nullified_by.sql:null:0dbcaf396100c900d013daec90fc44d829b1b4cb:create

create index halodb.idx_meddra_synonym_nullified_by on
    halodb.meddra_synonym (
        nullified_by
    );

