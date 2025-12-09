-- liquibase formatted sql
-- changeset HALODB:1764329269396 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_cntry_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_cntry_ver_e.sql:null:3d99b285ecb689a33f0f0302daebbda5500917fa:create

create index halodb.idx_whodd_c_med_prod_cntry_ver_e on
    halodb.whodd_c_med_prod (
        country,
        whodd_c_version_id,
        entity_id
    );

