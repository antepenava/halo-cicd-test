-- liquibase formatted sql
-- changeset HALODB:1764329093239 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_idf_drug_comb_generic_name_kanji.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_idf_drug_comb_generic_name_kanji.sql:null:17e9d919b03c1d9e76fcb8296bb84db979918efa:create

create index halodb.cidx_idf_drug_comb_generic_name_kanji on
    halodb.idf_drug_combined (
        generic_name_kanji
    )
        indextype is ctxsys.context;

