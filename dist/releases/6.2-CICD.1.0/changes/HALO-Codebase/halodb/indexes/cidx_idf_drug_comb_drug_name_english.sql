-- liquibase formatted sql
-- changeset HALODB:1764329092992 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_idf_drug_comb_drug_name_english.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_idf_drug_comb_drug_name_english.sql:null:413ef205d8ed787d960b4426d775e22f5d4bf8ae:create

create index halodb.cidx_idf_drug_comb_drug_name_english on
    halodb.idf_drug_combined (
        drug_name_english
    )
        indextype is ctxsys.context;

