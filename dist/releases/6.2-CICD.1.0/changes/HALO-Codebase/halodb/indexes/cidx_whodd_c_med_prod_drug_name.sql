-- liquibase formatted sql
-- changeset HALODB:1764329094658 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_med_prod_drug_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_med_prod_drug_name.sql:null:05c3f7b77b314f442c9ccc902b8510e6a0bcd04b:create

create index halodb.cidx_whodd_c_med_prod_drug_name on
    halodb.whodd_c_med_prod (
        drug_name
    )
        indextype is ctxsys.context;

