-- liquibase formatted sql
-- changeset HALODB:1764329094870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_med_prod_ings_str.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_med_prod_ings_str.sql:null:a50d382884e82c2e22ade5990c74df842263598a:create

create index halodb.cidx_whodd_c_med_prod_ings_str on
    halodb.whodd_c_med_prod (
        ings_str
    )
        indextype is ctxsys.context;

