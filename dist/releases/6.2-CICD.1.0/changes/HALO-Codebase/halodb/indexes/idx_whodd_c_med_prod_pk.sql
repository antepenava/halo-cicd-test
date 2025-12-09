-- liquibase formatted sql
-- changeset HALODB:1764329270979 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_pk.sql:null:70ed4ae5520f09bb06581cd21a8d1806e9d190b0:create

create unique index halodb.idx_whodd_c_med_prod_pk on
    halodb.whodd_c_med_prod (
        whodd_c_med_prod_id
    );

