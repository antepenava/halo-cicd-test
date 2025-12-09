-- liquibase formatted sql
-- changeset HALODB:1764329270395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_ings_str_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_ings_str_ver_e.sql:null:78a65dbf5205a44d2e924b9ca561d5b5b0c24833:create

create index halodb.idx_whodd_c_med_prod_ings_str_ver_e on
    halodb.whodd_c_med_prod (
        ings_str,
        whodd_c_version_id,
        entity_id
    );

