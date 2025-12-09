-- liquibase formatted sql
-- changeset HALODB:1764329092939 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_idf_drug_comb_all_names.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_idf_drug_comb_all_names.sql:null:a58b9d32dc8b9f306c0de5503da9a1af1f7689f1:create

create index halodb.cidx_idf_drug_comb_all_names on
    halodb.idf_drug_combined (
        all_names
    )
        indextype is ctxsys.context;

