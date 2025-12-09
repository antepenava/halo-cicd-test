-- liquibase formatted sql
-- changeset HALODB:1764329095125 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_pharma_prod_ings_str.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_pharma_prod_ings_str.sql:null:9565e3098f0d9dcc9449bab8d68073eda54a36d4:create

create index halodb.cidx_whodd_c_pharma_prod_ings_str on
    halodb.whodd_c_pharma_prod (
        ings_str
    )
        indextype is ctxsys.context;

