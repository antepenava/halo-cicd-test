-- liquibase formatted sql
-- changeset HALODB:1764329093108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_idf_drug_comb_drug_name_kanji.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_idf_drug_comb_drug_name_kanji.sql:null:b7cbd79d40c4ac182c3145826e1e8b114f40842b:create

create index halodb.cidx_idf_drug_comb_drug_name_kanji on
    halodb.idf_drug_combined (
        drug_name_kanji
    )
        indextype is ctxsys.context;

