-- liquibase formatted sql
-- changeset HALODB:1764329094941 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_med_prod_ings_str_phf.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_med_prod_ings_str_phf.sql:null:2b51bcd810cd650dfae0df34635c1e5e0cd530b8:create

create index halodb.cidx_whodd_c_med_prod_ings_str_phf on
    halodb.whodd_c_med_prod (
        ings_str_phf
    )
        indextype is ctxsys.context;

