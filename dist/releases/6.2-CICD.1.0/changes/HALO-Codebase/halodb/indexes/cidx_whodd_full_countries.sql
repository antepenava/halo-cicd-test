-- liquibase formatted sql
-- changeset HALODB:1764329095448 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_countries.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_countries.sql:null:2b67883afae0614325458bb2e3a172de8dfba0ac:create

create index halodb.cidx_whodd_full_countries on
    halodb.whodd_c_full (
        countries
    )
        indextype is ctxsys.context;

