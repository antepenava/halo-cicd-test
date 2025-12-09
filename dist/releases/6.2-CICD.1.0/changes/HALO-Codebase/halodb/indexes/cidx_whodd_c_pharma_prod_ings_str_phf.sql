-- liquibase formatted sql
-- changeset HALODB:1764329095189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_pharma_prod_ings_str_phf.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_pharma_prod_ings_str_phf.sql:null:a8ae963378d901c8706b205f85184f8fbfdb7757:create

create index halodb.cidx_whodd_c_pharma_prod_ings_str_phf on
    halodb.whodd_c_pharma_prod (
        ings_str_phf
    )
        indextype is ctxsys.context;

