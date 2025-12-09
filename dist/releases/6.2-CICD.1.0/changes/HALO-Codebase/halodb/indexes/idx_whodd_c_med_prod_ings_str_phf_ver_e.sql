-- liquibase formatted sql
-- changeset HALODB:1764329270328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_ings_str_phf_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_ings_str_phf_ver_e.sql:null:02939649504d931b0ee2951c4c152e9b136c28a0:create

create index halodb.idx_whodd_c_med_prod_ings_str_phf_ver_e on
    halodb.whodd_c_med_prod (
        ings_str_phf,
        whodd_c_version_id,
        entity_id
    );

