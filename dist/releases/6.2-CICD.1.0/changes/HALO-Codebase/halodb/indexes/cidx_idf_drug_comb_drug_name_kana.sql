-- liquibase formatted sql
-- changeset HALODB:1764329093054 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_idf_drug_comb_drug_name_kana.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_idf_drug_comb_drug_name_kana.sql:null:4fb08f1ac49dfc16a72b66be4f99f80309ff7e0c:create

create index halodb.cidx_idf_drug_comb_drug_name_kana on
    halodb.idf_drug_combined (
        drug_name_kana
    )
        indextype is ctxsys.context;

