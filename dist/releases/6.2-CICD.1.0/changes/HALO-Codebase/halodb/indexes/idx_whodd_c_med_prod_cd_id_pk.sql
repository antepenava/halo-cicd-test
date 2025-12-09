-- liquibase formatted sql
-- changeset HALODB:1764329268951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_cd_id_pk.sql:null:a9d4637094b459ac3effb737b4cbda3f2604ef99:create

create unique index halodb.idx_whodd_c_med_prod_cd_id_pk on
    halodb.whodd_c_med_prod_cd (
        whodd_c_med_prod_cd_id
    );

