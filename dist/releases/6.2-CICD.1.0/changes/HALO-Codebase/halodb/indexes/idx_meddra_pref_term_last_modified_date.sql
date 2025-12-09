-- liquibase formatted sql
-- changeset HALODB:1764329183990 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_last_modified_date.sql:null:f70e3e9db40ee96c3130c52aa92482254fc2ccd8:create

create index halodb.idx_meddra_pref_term_last_modified_date on
    halodb.meddra_pref_term (
        last_modified_date
    );

