-- liquibase formatted sql
-- changeset HALODB:1764329094800 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_med_prod_ings_phf.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_med_prod_ings_phf.sql:null:7422b7e2ee71c30a9d0c8139c0b5b81063e9f094:create

create index halodb.cidx_whodd_c_med_prod_ings_phf on
    halodb.whodd_c_med_prod (
        ings_phf
    )
        indextype is ctxsys.context;

