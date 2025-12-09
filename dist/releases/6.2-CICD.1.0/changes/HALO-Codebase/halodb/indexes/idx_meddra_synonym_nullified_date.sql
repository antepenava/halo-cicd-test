-- liquibase formatted sql
-- changeset HALODB:1764329199683 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_nullified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_nullified_date.sql:null:718fb19e9d1abe85f72c3803f72e1948bf94e1ae:create

create index halodb.idx_meddra_synonym_nullified_date on
    halodb.meddra_synonym (
        nullified_date
    );

