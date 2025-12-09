-- liquibase formatted sql
-- changeset HALODB:1764329093173 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_idf_drug_comb_generic_name_kana.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_idf_drug_comb_generic_name_kana.sql:null:7bc26f8c44e7824309cd26c7bbd82d2c44983437:create

create index halodb.cidx_idf_drug_comb_generic_name_kana on
    halodb.idf_drug_combined (
        generic_name_kana
    )
        indextype is ctxsys.context;

