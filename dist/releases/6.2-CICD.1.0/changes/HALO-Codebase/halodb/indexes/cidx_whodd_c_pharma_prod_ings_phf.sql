-- liquibase formatted sql
-- changeset HALODB:1764329095070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_pharma_prod_ings_phf.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_pharma_prod_ings_phf.sql:null:bf3ff123ff85669ea4e66a472723d9693fb1f21a:create

create index halodb.cidx_whodd_c_pharma_prod_ings_phf on
    halodb.whodd_c_pharma_prod (
        ings_phf
    )
        indextype is ctxsys.context;

