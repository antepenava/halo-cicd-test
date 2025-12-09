-- liquibase formatted sql
-- changeset HALODB:1764329095010 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_pharma_prod_ings.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_pharma_prod_ings.sql:null:6815f4e540ace7d17e0a6996af420ae3abf78f9e:create

create index halodb.cidx_whodd_c_pharma_prod_ings on
    halodb.whodd_c_pharma_prod (
        ings
    )
        indextype is ctxsys.context;

