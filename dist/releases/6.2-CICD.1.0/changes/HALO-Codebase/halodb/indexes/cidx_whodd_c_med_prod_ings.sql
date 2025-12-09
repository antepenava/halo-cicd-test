-- liquibase formatted sql
-- changeset HALODB:1764329094734 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_med_prod_ings.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_med_prod_ings.sql:null:255189664e59e73812fe239cb553a62fce5e6f1f:create

create index halodb.cidx_whodd_c_med_prod_ings on
    halodb.whodd_c_med_prod (
        ings
    )
        indextype is ctxsys.context;

